From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: update 3
Date: Mon, 04 Nov 2019 09:46:18 +0000
Message-ID: <72756.r310957388@nixpkgs.nixlore.dev>
In-Reply-To: <72756@nixpkgs.nixlore.dev>
References: <72756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72756#pullrequestreview-310957388
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

works as expected with
```
[01:43:17] jon@jon-desktop /home/jon/projects/nixpkgs ((37e382e136d...))
$ nix-shell -p "with import ./. {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ ms-vscode.cpptools ];}"
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
