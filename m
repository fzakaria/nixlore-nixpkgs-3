From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.11.0 -> 2.11.2
Date: Tue, 06 Dec 2016 14:06:08 +0000
Message-ID: <20026.c265157541@nixpkgs.nixlore.dev>
In-Reply-To: <20026@nixpkgs.nixlore.dev>
References: <20026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20026#issuecomment-265157541
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chaddai @yochai I just wanted to ask how you guys use texstudio. When trying to compile a .tex file, I just get 
```
Error: Could not start the command: pdflatex -synctex=1 -interaction=nonstopmode asdf.tex
```
So there is a missing runtime dependency on pdflatex. 
So I'd like to know which one this is exactly (in terms of nix attribute) and if we could add this to the expression so that
`nix-shell -p texstudio` gives a usable shell.
