From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP emby: 3.5.2.0 -> 3.5.3.0 and migration from mono to dotnet
Date: Wed, 03 Oct 2018 17:34:26 +0000
Message-ID: <47659.c426727291@nixpkgs.nixlore.dev>
In-Reply-To: <47659@nixpkgs.nixlore.dev>
References: <47659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47659#issuecomment-426727291
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Execution of $out/bin/emby now fails with
```
Unhandled Exception: System.BadImageFormatException: Could not load file or assembly '/nix/store/0cjx8x3y29v6q1bfmxh1w4a8bmd5rfjj-emby-3.5.3.0/lib/emby-server/EmbyServer.dll'. The module was expected to contain an assembly manifest.
Aborted
```
