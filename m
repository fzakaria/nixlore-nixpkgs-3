From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 16:25:24 +0000
Message-ID: <19470.c253263769@nixpkgs.nixlore.dev>
In-Reply-To: <19470@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#issuecomment-253263769
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the `guile` build just succeeded on 10.11.2 (I had an old VM of it lying around) too. 

10.11:

```
[nix-shell:~/nixpkgs]$ git rev-parse HEAD
d8a0307a5d36551c641578a3bf1a7d29103df511

[nix-shell:~/nixpkgs]$ nix-build -A guile
/nix/store/nadp39ckpikcwi2215lzya9cwg5kr5p3-guile-2.0.12
```

10.12:

```
[nix-shell:~/Sandbox/nixpkgs]$ git rev-parse HEAD
d8a0307a5d36551c641578a3bf1a7d29103df511

[nix-shell:~/Sandbox/nixpkgs]$ nix-build -A guile
/nix/store/nadp39ckpikcwi2215lzya9cwg5kr5p3-guile-2.0.12
```
