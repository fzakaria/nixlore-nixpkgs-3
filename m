From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-fmt: upgrade cargo fetcher and cargoSha256
Date: Sun, 16 Feb 2020 21:27:43 +0000
Message-ID: <80299.c586756108@nixpkgs.nixlore.dev>
In-Reply-To: <80299@nixpkgs.nixlore.dev>
References: <80299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80299#issuecomment-586756108
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under the directory produced by `nix-review pr 80299 --eval ofborg`:
`time "fd --extension nix --exec nixpkgs-fmt"`
```
real	0m6.313s
user	0m32.337s
sys	0m16.287s
```
:astonished: 
Seems to work fine, thanks!
