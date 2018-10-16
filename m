From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 16 Oct 2018 03:55:44 +0000
Message-ID: <48286.c430092087@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430092087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=5911775a-d0fb-4861-a9b9-3b844eb8b396)

The following builds were skipped because they don't evaluate on aarch64-linux: pkgsCross.avr.hello

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.avr.hello' because:
error: attribute 'avr' in selection path 'pkgsCross.avr.hello' not found

```
