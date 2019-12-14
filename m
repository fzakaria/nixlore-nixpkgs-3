From: "mrkgnao" <mrkgnao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use cm-super with TeXLive
Date: Sat, 14 Dec 2019 03:03:29 +0000
Message-ID: <75612.c565675598@nixpkgs.nixlore.dev>
In-Reply-To: <75612@nixpkgs.nixlore.dev>
References: <75612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75612#issuecomment-565675598
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, `\usepackage{cm-super}` doesn't work; i'd like to use Concrete in my document

```
$ kpsewhich type1ec.sty
/nix/store/816j489jwv6jii5p7kxmh7siwpjg764p-texlive-combined-2018/share/texmf/tex/latex/cm-super/type1ec.sty
```

maybe the 2018 vs 2019 is the problem?
