From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: latex: can't find cleveref.sty even though kpsewhich finds it
Date: Mon, 05 Mar 2018 06:58:07 +0000
Message-ID: <36325.c370326764@nixpkgs.nixlore.dev>
In-Reply-To: <36325@nixpkgs.nixlore.dev>
References: <36325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36325#issuecomment-370326764
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought of that too but the paths given by :VimtexInfo match, I have no latex/latexmk in PATH either.
```
  compiler: latexmk
    backend: nvim
    latexmk executable: /nix/store/y6bn4fly4w71w7nhhnsmsb6qgfmrm7hl-texlive-combined-2017/bin/latexmk
    output: /tmp/nvimgAIfnC/2
    configuration: 
      continuous: 1
      callback: 1
      latexmk options:
        -verbose
        -pdf
        -file-line-error
        -synctex=1
        -interaction=nonstopmode
```
