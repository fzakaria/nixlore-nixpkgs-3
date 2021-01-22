From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Fri, 22 Jan 2021 17:53:56 +0000
Message-ID: <17162.c765584169@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-765584169
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unreal Engine build how-to https://github.com/EpicGames/UnrealEngine/blob/release/Engine/Build/BatchFiles/Linux/README.md
states clang 3.5-3.9 is required. But only clang >= 5 is available starting from nixos-20.03.

The same thing for mono, version 3 is required, version >= 4 is available.

Either UE build instructions are outdated, either it's hardly build-able on recent distros. 
By the way, wiki https://www.ue4community.wiki/legacy/building-on-linux-qr8t0si2 suggests to use ubuntu-16.04 :(
