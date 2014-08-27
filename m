From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: Don't use --tmpdir for mktemp
Date: Wed, 27 Aug 2014 08:54:36 +0000
Message-ID: <3806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3806
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No --tmpdir for Darwin

Related to f83af95f8a54d0375ac6e159b663de887ba5b6a6:

```
build-support: Use mktemp -d in nix-prefetch-*.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3806
base-commit: 4061c18c9878ca4b97a0e97debd5c533fc1422ff
