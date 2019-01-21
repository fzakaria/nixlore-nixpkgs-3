From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: 0.6.5 -> 0.7.2
Date: Mon, 21 Jan 2019 14:47:13 +0000
Message-ID: <54412.c456098066@nixpkgs.nixlore.dev>
In-Reply-To: <54412@nixpkgs.nixlore.dev>
References: <54412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54412#issuecomment-456098066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann can you disable aarch64? 

```
building
Unknown Architecture 'unknown'. Supported: x86, x86_64
builder for '/nix/store/d7p237bwd8ng0yhi5l3zsslmvxf1j2ba-teeworlds-0.7.2.drv' failed with exit code 1
error: build of '/nix/store/d7p237bwd8ng0yhi5l3zsslmvxf1j2ba-teeworlds-0.7.2.drv' failed
AUTO  sdl                  using pkg-config,AUTO  freetype             using pkg-config,,notes:,saved configuration to 'config.lua',,building,Unknown Architecture 'unknown'. Supported: x86, x86_64,builder for '/nix/store/d7p237bwd8ng0yhi5l3zsslmvxf1j2ba-teeworlds-0.7.2.drv' failed with exit code 1,error: build of '/nix/store/d7p237bwd8ng0yhi5l3zsslmvxf1j2ba-teeworlds-0.7.2.drv' failed
```
