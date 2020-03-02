From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: update-5
Date: Mon, 02 Mar 2020 06:51:56 +0000
Message-ID: <81453.r366978905@nixpkgs.nixlore.dev>
In-Reply-To: <81453@nixpkgs.nixlore.dev>
References: <81453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81453#pullrequestreview-366978905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

runs fine with
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-81453]$ nix-shell --pure -p "with import ./nixpkgs {}; vscode-with-extensions.override {vscodeExtensions = with vscode-extensions; [ ms-python.python WakaTime.vscode-wakatime ];}"
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
