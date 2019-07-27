From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Sat, 27 Jul 2019 08:38:35 +0000
Message-ID: <65354.c515667244@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-515667244
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper is working but I still can't run the application without installing it:
```
[nix-shell:~/.cache/nix-review/pr-65354-4]$ results/matrique/bin/spectral
DPI: 1
Cannot mix incompatible Qt library (version 0x50c00) with this library (version 0x50c03)
Aborted
```
@ttuegel do you know what's happening here?
