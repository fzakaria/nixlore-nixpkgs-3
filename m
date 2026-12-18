From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numcodecs: 0.16.5 -> 0.17.1
Date: Fri, 18 Dec 2026 20:21:07 +0000
Message-ID: <601825.rc4982824789@nixpkgs.nixlore.dev>
In-Reply-To: <601825.patch.88f18a839672@nixpkgs.nixlore.dev>
References: <601825@nixpkgs.nixlore.dev> <601825.patch.88f18a839672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601825#discussion_r4982824789
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218202107.rk_-huC4nKABLdWOYmTfVHmSRNWcFkoFKabvAzZ-qR0@z>

> diff --git a/pkgs/development/python-modules/numcodecs/default.nix b/pkgs/development/python-modules/numcodecs/default.nix

```suggestion
  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
```
