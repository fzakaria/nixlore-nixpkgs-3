From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.cmschuetz12.wal: init at 0.1.0
Date: Wed, 02 Oct 2019 04:41:54 +0000
Message-ID: <69813.r296010718@nixpkgs.nixlore.dev>
In-Reply-To: <69813@nixpkgs.nixlore.dev>
References: <69813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69813#pullrequestreview-296010718
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested using:
```
[21:40:08] jon@jon-desktop /home/jon/projects/nixpkgs ((c05a4a121a4...))
$ nix-shell -p "with import ./. {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ cmschuetz12.wal ];}"
...
building '/nix/store/j74qlgcvi02nqnr9lbzbcbyv2vmw3qk8-vscode-with-extensions-1.38.1.drv'...

[nix-shell:/home/jon/projects/nixpkgs]$ code
```

shows correct extension installed in vscode

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
