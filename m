From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 16 Oct 2018 03:56:29 +0000
Message-ID: <48286.c430092194@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430092194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=b5c8284f-a5ae-4c95-a6e0-7d0541ac4ae7)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsCross.arduino-avr.hello

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.arduino-avr.hello' because:
error: attribute 'arduino-avr' in selection path 'pkgsCross.arduino-avr.hello' not found

```
