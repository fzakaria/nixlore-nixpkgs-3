From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS unstable fails to build warlock
Date: Sun, 07 May 2017 16:38:03 +0000
Message-ID: <25470.c299718103@nixpkgs.nixlore.dev>
In-Reply-To: <25470@nixpkgs.nixlore.dev>
References: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470#issuecomment-299718103
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not really sure how that is supposed to work:

```
git fetch channels && git checkout channels/nixos-unstable && nix-build -A python.pkgs.warlock
fatal: Not a git repository (or any of the parent directories): .git
```
