From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 16 Oct 2018 03:59:22 +0000
Message-ID: <48286.c430092649@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430092649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=5d397566-101a-404b-a7d9-4f0689859b56)

The following builds were skipped because they don't evaluate on x86_64-linux: pkgsCross.arduino-avr.hello

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.arduino-avr.hello' because:
error: attribute 'arduino-avr' in selection path 'pkgsCross.arduino-avr.hello' not found

```
