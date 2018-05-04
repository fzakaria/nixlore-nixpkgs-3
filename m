From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc49: backport retpoline support
Date: Fri, 04 May 2018 13:52:43 +0000
Message-ID: <39914.c386608127@nixpkgs.nixlore.dev>
In-Reply-To: <39914@nixpkgs.nixlore.dev>
References: <39914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39914#issuecomment-386608127
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built  `fondationdb` locally:
``` 
nix-build -A foundationdb
/nix/store/qq8xfnz2r6s0p9zlv5n0a1ahq1v54sjl-foundationdb-5.1.7
/nix/store/ghbwyicmh69mwz2mz3qaxz6qll21bf4y-foundationdb-5.2.0pre1488_18f34548
/nix/store/fvcj689hxg7jcaw5ijph7p66nqzfc1lp-foundationdb-6.0.0pre1636_1265a7b6
```
