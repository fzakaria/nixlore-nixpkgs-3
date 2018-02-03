From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Carnix: 0.5.0 -> 0.6.0
Date: Sat, 03 Feb 2018 07:27:54 +0000
Message-ID: <34238.c362787073@nixpkgs.nixlore.dev>
In-Reply-To: <34238@nixpkgs.nixlore.dev>
References: <34238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34238#issuecomment-362787073
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty derivation:
```
$ tree (nix-build -A carnix)
/nix/store/wfm73abpi1r8pi74f6l4xnnybq3wvzaa-rust_carnix-0.6.0
└── lib
    └── link

1 directory, 1 file
```
