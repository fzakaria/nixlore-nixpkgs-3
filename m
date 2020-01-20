From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet cannot find libX11.so.6
Date: Mon, 20 Jan 2020 07:05:36 +0000
Message-ID: <61229.c576135430@nixpkgs.nixlore.dev>
In-Reply-To: <61229@nixpkgs.nixlore.dev>
References: <61229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61229#issuecomment-576135430
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~]$ dotnet build ; dotnet run
Microsoft ® Build Engine version 16.4.0+e901037fe for .NET Core
Copyright © Microsoft Corporation. All rights reserved.

Restore completed in 25.9 ms for /home/user/Proj.csproj.
Proj -> /home/user/Proj/bin/Debug/netcoreapp3.1/Proj.dll

Build succeeded.
0 Warning(s)
0 Error(s)

Time Elapsed 00:00:00.86
Unhandled exception. System.NullReferenceException: Object reference not set to an instance of an object.
at Avalonia.Shared.PlatformSupport.StandardRuntimePlatform.UnmanagedBlob.DoDispose()
at Avalonia.Shared.PlatformSupport.StandardRuntimePlatform.UnmanagedBlob.Finalize()
