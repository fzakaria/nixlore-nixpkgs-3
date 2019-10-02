From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.james-yu.latex-workshop: init at 8.2.0
Date: Wed, 02 Oct 2019 04:33:42 +0000
Message-ID: <69816.r296009419@nixpkgs.nixlore.dev>
In-Reply-To: <69816@nixpkgs.nixlore.dev>
References: <69816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69816#pullrequestreview-296009419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[21:31:04] jon@jon-desktop /home/jon/projects/nixpkgs ((3fbbab6bfd7...))
$ nix-shell -p "with import ./. {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ james-yu.latex-workshop];}"
these derivations will be built:
  /nix/store/cwp4xbsn1s2z5ra6qb50h81371p5fpx7-vscode-extensions-1.38.1.drv
  /nix/store/2azknc00vgahxfjkmisb54yqn5ss9v24-vscode-with-extensions-1.38.1.drv
building '/nix/store/cwp4xbsn1s2z5ra6qb50h81371p5fpx7-vscode-extensions-1.38.1.drv'...
created 1 symlinks in user environment
building '/nix/store/2azknc00vgahxfjkmisb54yqn5ss9v24-vscode-with-extensions-1.38.1.drv'...

[nix-shell:/home/jon/projects/nixpkgs]$ code
```
shows a vscode installation with the latex-workshop installed

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
