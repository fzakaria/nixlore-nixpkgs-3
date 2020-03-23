From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2020.2.64397 -> 2020.3.69010
Date: Mon, 23 Mar 2020 06:00:11 +0000
Message-ID: <83175.r379149691@nixpkgs.nixlore.dev>
In-Reply-To: <83175@nixpkgs.nixlore.dev>
References: <83175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83175#pullrequestreview-379149691
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

works fine with:
```
nix-shell -p "with import ./nixpkgs {}; vscode-with-extensions.override { vscodeExtensions = with vscode-extensions; [ms-python.python];}"
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
