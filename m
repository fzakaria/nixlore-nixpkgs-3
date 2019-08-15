From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] vscode-extensions.ms-python.python: 2019.6.24221 -> 2019.8.29288
Date: Thu, 15 Aug 2019 15:49:41 +0000
Message-ID: <66501.c521691098@nixpkgs.nixlore.dev>
In-Reply-To: <66501@nixpkgs.nixlore.dev>
References: <66501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66501#issuecomment-521691098
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried a basic `dotnetBuildPackage` and I'm getting
```
ms-python-language-server-unstable> __________________________________________________
ms-python-language-server-unstable> /build/Impl/Microsoft.Python.LanguageServer.csproj: error : /build/Impl/Microsoft.Python.LanguageServer.csproj: The default XML namespace of the project must be the MSBuild XML namespace. If the project is authored in the MSBuild 2003 format, please add xmlns="http://schemas.microsoft.com/developer/msbuild/2003" to the <Project> element. If the project has been authored in the old 1.0 or 1.2 format, please convert it to MSBuild 2003 format.  
```
