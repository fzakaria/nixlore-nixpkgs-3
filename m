From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.2.2 -> 1.3.0
Date: Sun, 13 Oct 2019 03:14:29 +0000
Message-ID: <71037.r301030700@nixpkgs.nixlore.dev>
In-Reply-To: <71037@nixpkgs.nixlore.dev>
References: <71037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71037#pullrequestreview-301030700
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look reasonable to me - the only real difference upstream appears to be the small vs. large database distinction, which is non-breaking. Thanks!

EDIT: though it appears that you've got a hash mismatch to fix:
```
hash mismatch in fixed-output derivation '/nix/store/agqaimxlcbpyk06kayfpxbii1rd104s6-syncthing-1.3.0-go-modules':
  wanted: sha256:1349in0mi2zx6ikw6nfir4vmsjk92j0hkw66ryqw8nvv8f51vn18
  got:    sha256:1id94ql2kfn1zb36kwwym3aq4j9h2wjdxb6r6wfwxqq6p5p4xixr
```

Reviewed-by: andrew-d <andrew-d@users.noreply.github.com>
