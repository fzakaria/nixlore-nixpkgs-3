From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mumble doesn't display anything
Date: Wed, 28 Nov 2018 23:52:41 +0000
Message-ID: <51196.c442651430@nixpkgs.nixlore.dev>
In-Reply-To: <51196@nixpkgs.nixlore.dev>
References: <51196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51196#issuecomment-442651430
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-git mumble also complains about OpenGL stuff:
```
Plugins: Failed to load libmumble.so.1.2.19: Cannot load library /nix/store/9nck97sy499g5r5rvpdhppp0hpcv7hbf-mumble-1.2.19/lib/libmumble.so.1.2.19: (/nix/store/9nck97sy499g5r5rvpdhppp0hpcv7hbf-mumble-1.2.19/lib/libmumble.so.1.2.19: undefined symbol: glPopClientAttrib)
```

but this doesn't seem to be related, 6370fa197f40060e592cafc792e8150b641a4e81 fixes this error message but not the blank window issue.
