From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Paket: 1.18.2 -> 5.179.1
Date: Sat, 15 Sep 2018 14:01:32 +0000
Message-ID: <46701.c421575110@nixpkgs.nixlore.dev>
In-Reply-To: <46701@nixpkgs.nixlore.dev>
References: <46701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46701#issuecomment-421575110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46701&attempt_id=1f5ab6b8-9134-4ffd-832b-a707adbb0e01)

Attempted: dotnetPackages.Paket

Partial log (click to expand)
```
'tools/netcoreapp2.0/runtimes/win/lib/netstandard2.0/System.Security.Cryptography.ProtectedData.dll' -> '/nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1/lib/dotnet/Paket/tools/netcoreapp2.0/runtimes/win/lib/netstandard2.0/System.Security.Cryptography.ProtectedData.dll'
'tools/paket.exe' -> '/nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1/lib/dotnet/Paket/tools/paket.exe'
/nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1 /build
/build
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1
patching script interpreter paths in /nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1
checking for references to /build in /nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1...
/nix/store/y8v94dkmsdwsi1gis17ifrpxr13dyj4w-Paket-5.179.1
```
