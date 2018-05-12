From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefox, firefox-bin: 59.0.2 -> 59.0.3, firefox-esr: 2.7.3esr -> 52.7.4esr
Date: Sat, 12 May 2018 18:30:03 +0000
Message-ID: <40006.c388574038@nixpkgs.nixlore.dev>
In-Reply-To: <40006@nixpkgs.nixlore.dev>
References: <40006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40006#issuecomment-388574038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40006&attempt_id=33ad4a55-4aa2-4e91-9c15-9b31700ad435)

Attempted: nss

Partial log (click to expand)
```
cannot build derivation '/nix/store/jagbxb72m22vy9fhrhngycii2yjy56hi-apple-framework-NetFS.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zaaj63j0lhfhfnzqy1w7bjs2z7l815x2-apple-framework-OpenDirectory.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cy5xx2s0flif03rs5f25kxvp9ihmrh0i-apple-framework-CoreAudio.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qpxsdk04iaq2dc6slfl1lank6x8z8mi2-apple-framework-DiskArbitration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zw7hp9xj62ghhxpx07m2941nvps11g0n-apple-framework-Security.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/yhi3zqr5iafb8kh673iir472lizd9i9v-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qjmjz0l850zgsn6k1pkinvc5z1pnk76a-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/p17l9qsvknfrwmbri387qp9qmscam78m-nspr-4.19.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5nqzlyq49nl8l7ppcdsm6rdc4p2i4c9k-nss-3.36.1.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5nqzlyq49nl8l7ppcdsm6rdc4p2i4c9k-nss-3.36.1.drv' failed
```
