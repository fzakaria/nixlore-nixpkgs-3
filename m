From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.35 -> 3.36.1
Date: Mon, 16 Apr 2018 00:58:00 +0000
Message-ID: <38974.c381452644@nixpkgs.nixlore.dev>
In-Reply-To: <38974@nixpkgs.nixlore.dev>
References: <38974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38974#issuecomment-381452644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38974&attempt_id=f86f5566-ac6e-4021-b404-25b01c8d2eb6)

Attempted: nss, nspr

Partial log (click to expand)
```
cannot build derivation '/nix/store/py24b7is5hn8wfyl1rbwimbp7dh6bdxs-apple-framework-NetFS.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d9lddhpg9zrsr12wm4rv2xis0dnx7a2n-apple-framework-OpenDirectory.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/3y36aycryrp3rxgndcvsy3ila3w2iz3m-apple-framework-CoreAudio.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vwngb4sn34983ddip73gdygvrl7xq4v8-apple-framework-DiskArbitration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/wh6qvsn2d7s2z1l0yn5s3pkv8s9jr9wx-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8h72y8i71wyj74yif32jr8b7zqkz88rz-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/v1ws1li94y1l3kwfk05sdaswlar2knzi-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/jd5ppzsyykfgfxn0748g3wkx1gsnvxil-nspr-4.19.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zayaf2mxbzn6qzxxgp8f6dgapqwdjwn4-nss-3.36.1.drv': 8 dependencies couldn't be built
error: build of '/nix/store/jd5ppzsyykfgfxn0748g3wkx1gsnvxil-nspr-4.19.drv', '/nix/store/zayaf2mxbzn6qzxxgp8f6dgapqwdjwn4-nss-3.36.1.drv' failed
```
