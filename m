From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scc: init at 2.8.0
Date: Wed, 09 Oct 2019 16:31:15 +0000
Message-ID: <70830.r299541902@nixpkgs.nixlore.dev>
In-Reply-To: <70830@nixpkgs.nixlore.dev>
References: <70830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70830#pullrequestreview-299541902
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you remove the `scripts` executable, seems to be a dev tool

```
[nix-shell:/home/jon/.cache/nix-review/pr-70830]$ ls ./results/scc/bin/
scc  scripts
```
