From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mono: drop minor versions and upgrade to 5.16.0.220
Date: Sun, 23 Dec 2018 18:04:48 +0000
Message-ID: <52712.c449653980@nixpkgs.nixlore.dev>
In-Reply-To: <52712@nixpkgs.nixlore.dev>
References: <52712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52712#issuecomment-449653980
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone know how to track down this Debian patch from @abbradar's commit?

```nix
    # Use built frameworks instead of pre-built reference assemblies.
    (fetchpatch {
      url = "https://anonscm.debian.org/cgit/pkg-mono/packages/mono.git/patch/?id=3cfd6a21f889eebe24e124c1e96d6d05ed722142";
      sha256 = "1y4y6sks7magxqm34m8ywi6yrgan037nzgkwhrq620sfkddialr4";
    })
```
