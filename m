From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.skyapps.fish-vscode init at 0.2.1
Date: Wed, 02 Oct 2019 04:37:56 +0000
Message-ID: <69814.r296010085@nixpkgs.nixlore.dev>
In-Reply-To: <69814@nixpkgs.nixlore.dev>
References: <69814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69814#pullrequestreview-296010085
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested using:
```
[21:35:44] jon@jon-desktop /home/jon/projects/nixpkgs ((3bb2b3f8d39...))
$ nix-shell -p "with import ./. {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ skyapps.fish-vscode ];}"
...
building '/nix/store/m7l38k9n2kyvmh7k542w2hbdmgczdb5b-vscode-with-extensions-1.38.1.drv'...

[nix-shell:/home/jon/projects/nixpkgs]$ code
```
shows vscode with extension installed

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
