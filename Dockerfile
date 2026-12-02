# Используем официальный образ .NET SDK для сборки
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Копируем файл проекта и восстанавливаем зависимости
COPY ["wt-lab12-12auth-validation-makarevich.csproj", "./"]
RUN dotnet restore "wt-lab12-12auth-validation-makarevich.csproj"

# Копируем всё остальное и собираем
COPY . .
RUN dotnet publish "wt-lab12-12auth-validation-makarevich.csproj" -c Release -o /app/publish

# Финальный образ для запуска
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

# Render требует, чтобы приложение слушало порт 10000
ENV ASPNETCORE_URLS=http://+:10000
EXPOSE 10000

ENTRYPOINT ["dotnet", "wt-lab12-12auth-validation-makarevich.dll"]