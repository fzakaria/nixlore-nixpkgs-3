From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromGitHub: add fetchSubmodules option
Date: Fri, 18 Nov 2016 11:31:51 +0000
Message-ID: <20518.c261511192@nixpkgs.nixlore.dev>
In-Reply-To: <20518@nixpkgs.nixlore.dev>
References: <20518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20518#issuecomment-261511192
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rasen@ashmalko ~/nixpkgs> nix-shell -p nox --run 'nox-review -k pr 20518'
=== Reviewing PR 20518 : fetchFromGitHub: add fetchSubmodules option
==> We're in a git repo, trying to fetch it
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
... md5 warnings
Nothing changed
```
