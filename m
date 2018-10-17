From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Let folks try xi-editor (`xi-core`) and various front-ends.
Date: Wed, 17 Oct 2018 18:54:27 +0000
Message-ID: <48593.c430747105@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593#issuecomment-430747105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48593&attempt_id=d06be6b8-a90c-40e5-a676-4f57bd4994ad)

Attempted: kod, xi-core, xi-gtk

Partial log (click to expand)
```

error: Could not compile `xi-core`.

To learn more, run the command again with --verbose.
builder for '/nix/store/wblpc4pnjy01q58hm8s13jrajc746irs-xi-core-2018-10-16.drv' failed with exit code 101
cannot build derivation '/nix/store/rrjncw8s1zqq65i2vwsipn6vfmi3c4d3-wrapXiFrontend.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x81yznvdnw39yad54fw5scbdla3pzmva-wrapXiFrontend-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9rms3z03mdnrhn7jqxp3mj1w80ddc24i-kod-unstable-2018-10-16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s1f27ay1r8gmskwnln497ny6696zp6mk-xi-gtk-2018-07-30.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9rms3z03mdnrhn7jqxp3mj1w80ddc24i-kod-unstable-2018-10-16.drv', '/nix/store/s1f27ay1r8gmskwnln497ny6696zp6mk-xi-gtk-2018-07-30.drv', '/nix/store/wblpc4pnjy01q58hm8s13jrajc746irs-xi-core-2018-10-16.drv' failed
```
