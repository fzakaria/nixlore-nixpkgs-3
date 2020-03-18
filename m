From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CryptSSLeay: 0.72 -> 0.73_06
Date: Wed, 18 Mar 2020 03:45:37 +0000
Message-ID: <82644.r376546290@nixpkgs.nixlore.dev>
In-Reply-To: <82644@nixpkgs.nixlore.dev>
References: <82644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82644#pullrequestreview-376546290
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have had an error while it built.

```bash
builder for '/nix/store/kx96qdk5rwd2mavqhp8yrybapaiimq7p-rt-4.4.4.drv' failed with exit code 2; last 10 log lines:
     rt group (1000) ...MISSING
     web group (1000) ...MISSING
    web owner (1000) ...MISSING
  CLI missing dependencies:
  CORE missing dependencies:
  GD missing dependencies:
  GPG missing dependencies:
  MAILGATE missing dependencies:
  SOME DEPENDENCIES WERE MISSING.
  SQLITE missing dependencies:
cannot build derivation '/nix/store/smbnqd6ybi4sdlyzkz6vb9n72sh0xr7w-env.drv': 1 dependencies couldn't be built
[6 built (1 failed)]
error: build of '/nix/store/smbnqd6ybi4sdlyzkz6vb9n72sh0xr7w-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82644
1 package failed to build:
rt

11 package built:
debian-devscripts ikiwiki longview perl528Packages.BytesRandomSecure perl528Packages.CryptRandomSeed perl528Packages.CryptRandomTESHA2 perl528Packages.CryptSSLeay perl530Packages.BytesRandomSecure perl530Packages.CryptRandomSeed perl530Packages.CryptRandomTESHA2 perl530Packages.CryptSSLeay
```
