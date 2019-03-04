From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest sha256 for git-annex appears to be out of date
Date: Mon, 04 Mar 2019 18:52:02 +0000
Message-ID: <56836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56836
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the following when trying to update `git-annex` today:

```
Vulcan ~/Products $ nix build --option build-use-substitutes false darwin.pkgs.gitAndTools.git-annex
hash mismatch in fixed-output derivation '/nix/store/r71i5anr7k7514rq0rzx8bjdybjfj5sa-git-annex-7.20190219-src':
  wanted: sha256:1v2v6cwy957y5rgclb66ia7bl5j5mx291s3lh2swa39q3420m6v0
  got:    sha256:00k31p06pmzsd1gm3yw6b6sj06q9cj9cccxhqjqpzgyf1y5mjv2a
cannot build derivation '/nix/store/6c3mcr2sznbpdjb59a72vni5q3k3lmnx-git-annex-7.20190219.drv': 1 dependencies couldn't be built
```

@peti Is it safe to just update, or is this possibly a Darwin-related thing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56836
