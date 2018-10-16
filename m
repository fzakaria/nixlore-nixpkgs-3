From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Tue, 16 Oct 2018 03:55:35 +0000
Message-ID: <48286.c430092064@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-430092064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=3e04609b-547e-4a46-b13a-04fc33e73d6e)

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsCross.avr.hello

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.avr.hello' because:
error: attribute 'avr' in selection path 'pkgsCross.avr.hello' not found

```
