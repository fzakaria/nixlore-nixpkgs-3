From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] R: Use HTTPS for package generation, check BIOC version, use MRAN packages
Date: Tue, 24 Nov 2015 16:14:28 +0000
Message-ID: <11247.c159318320@nixpkgs.nixlore.dev>
In-Reply-To: <11247@nixpkgs.nixlore.dev>
References: <11247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11247#issuecomment-159318320
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test builds are running at http://hydra.cryp.to/jobset/nixpkgs/r-updates. We have one evaluation error so far:

```
in job ‘rPackages.tikzDevice.x86_64-linux’:
assertion failed at [1m/nix/store/6wvqixpyqpn0ppkk95wk9yaprh6a3v9z-git-export/pkgs/tools/typesetting/tex/texlive/default.nix[0m:11:9
```
