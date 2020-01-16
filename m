From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2019.10.44104 update language server
Date: Thu, 16 Jan 2020 06:31:21 +0000
Message-ID: <77793.r343696480@nixpkgs.nixlore.dev>
In-Reply-To: <77793@nixpkgs.nixlore.dev>
References: <77793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77793#pullrequestreview-343696480
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

works fine with:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-77793]$ nix-shell -p "with import ./nixpkgs {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ms-python.python];}"
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
