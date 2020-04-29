From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: apply patch for CVE-2020-6061/6062
Date: Wed, 29 Apr 2020 10:49:10 +0000
Message-ID: <86268.c621124323@nixpkgs.nixlore.dev>
In-Reply-To: <86268@nixpkgs.nixlore.dev>
References: <86268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86268#issuecomment-621124323
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, it still builds for me locally. I got the hash via `nix-prefetch-url` and that still gives me the same hash:

```
❯ nix-prefetch-url https://sources.debian.org/data/main/c/coturn/4.5.1.1-1.2/debian/patches/CVE-2020-6061+6062.patch
[0.0 MiB DL]
path is '/nix/store/2f4v3yx7744nn3h1cy9jabd5s12qpp2q-CVE-2020-6061+6062.patch'
0wsja9bahmyscigp6wfbwsn8dxbg92cnv8gm298k97yg3330lb29
```
