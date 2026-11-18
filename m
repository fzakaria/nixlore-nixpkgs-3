From: "robertoschiavone" <robertoschiavone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csharp-ls: 0.28.0 -> 0.30.0
Date: Wed, 18 Nov 2026 16:38:06 +0000
Message-ID: <589867.c6984946716@nixpkgs.nixlore.dev>
In-Reply-To: <589867@nixpkgs.nixlore.dev>
References: <589867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589867#issuecomment-6984946716
X-GitHub-Login: robertoschiavone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118163806.uCp6d_KYsI33nQ0kZbiSGHGM4OEfqUsIZ1Ye24NU2OY@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589867`
Commit: `59b3c211f8775c1881e989796293451a17dc8a63`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- csharp-ls

---

csharp-ls
<pre>https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&amp;framework_version=11.0.0&amp;arch=x64&amp;rid=linux-x64&amp;os=linux
Did not find version 0.29.0 in the output of the command /nix/store/r306q4wsipjff8pphiwwiq7wl44zk85x-csharp-ls-0.29.0/bin/csharp-ls --help
You must install or update .NET to run this application.

App: {{storeDir}}/lib/csharp-ls/csharp-ls
Architecture: x64
Framework: &#x27;Microsoft.NETCore.App&#x27;, version &#x27;11.0.0&#x27; (x64)
.NET location: {{storeDir}}/share/dotnet

The following frameworks were found:
  11.0.0-rc.3.26522.148 at [{{storeDir}}/share/dotnet/shared/Microsoft.NETCore.App]

Learn more:
https://aka.ms/dotnet/app-launch-failed

To install missing framework, download:
https://aka.ms/dotnet-core-applaunch?framework=Microsoft.NETCore.App&amp;framework_version=11.0.0&amp;arch=x64&amp;rid=linux-x64&amp;os=linux</pre>
