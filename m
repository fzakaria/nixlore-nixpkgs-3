From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update ocaml to 4.02.1
Date: Mon, 27 Jul 2015 08:31:19 +0000
Message-ID: <8931.c125125512@nixpkgs.nixlore.dev>
In-Reply-To: <8931@nixpkgs.nixlore.dev>
References: <8931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8931#issuecomment-125125512
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocaml-mode` still fails reliably on my box:

```
building path(s) ‘/nix/store/ww5dqgvjf2jd4rdc5wfiz63g408pnryj-ocaml-mode-4.02.1’
unpacking sources
unpacking source archive /nix/store/phnh5azcddmg15kwrjlya0nkjfc6516d-ocaml-4.02.1.tar.xz
source root is ocaml-4.02.1
patching sources
configuring
configure flags: -prefix /nix/store/ww5dqgvjf2jd4rdc5wfiz63g408pnryj-ocaml-mode-4.02.1 -no-tk -no-curses -no-pthread 
[ERROR!]Unknown option "-no-tk".
builder for ‘/nix/store/8vw7ds7q4b9pkv4bicnkg8jfkbhn8djj-ocaml-mode-4.02.1.drv’ failed with exit code 2
```

I am using nixpkgs 9d5508d85c33b8fb22d79dde6176792eac2c2696

Very strange
