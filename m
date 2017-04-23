From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Add Darwin as platform to various "broken" packages that actually build
Date: Sun, 23 Apr 2017 17:29:19 +0000
Message-ID: <25066.c296461924@nixpkgs.nixlore.dev>
In-Reply-To: <25066@nixpkgs.nixlore.dev>
References: <25066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25066#issuecomment-296461924
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you fix these?

```
in job ‘pkgs.corn’:
value is null while a set was expected, at [1m/nix/store/b3h0q1r7lja6a4c1yp9lfch15hjjsax2-git-export/lib/attrsets.nix[0m:199:76

in job ‘pkgs.vte’:
value is null while a set was expected, at [1m/nix/store/b3h0q1r7lja6a4c1yp9lfch15hjjsax2-git-export/lib/attrsets.nix[0m:199:76

in job ‘pkgs.fbida.x86_64-darwin’:
Package ‘sane-backends-1.0.25’ in ‘/nix/store/b3h0q1r7lja6a4c1yp9lfch15hjjsax2-git-export/pkgs/applications/graphics/sane/backends/generic.nix:62’ is not supported on ‘x86_64-darwin’, refusing to evaluate.
```
