From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: apply patch for CVE-2020-6061/6062
Date: Wed, 29 Apr 2020 10:45:17 +0000
Message-ID: <86268.c621122693@nixpkgs.nixlore.dev>
In-Reply-To: <86268@nixpkgs.nixlore.dev>
References: <86268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86268#issuecomment-621122693
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build:
```
hash mismatch in fixed-output derivation '/nix/store/1yq0fs91z4bidnsh3mbrfkrw5w5ky1i9-CVE-2020-6061+6062.patch':
  wanted: sha256:0wsja9bahmyscigp6wfbwsn8dxbg92cnv8gm298k97yg3330lb29
  got:    sha256:0fcy1wp91bb4hlhnp96sf9bs0d9hf3pwx5f7b1r9cfvr3l5c1bk2
```

Also, 19.09 backport is here: https://github.com/NixOS/nixpkgs/pull/86271
