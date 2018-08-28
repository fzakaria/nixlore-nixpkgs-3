From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: 6_x -> 8_x
Date: Tue, 28 Aug 2018 10:30:53 +0000
Message-ID: <45700.c416533763@nixpkgs.nixlore.dev>
In-Reply-To: <45700@nixpkgs.nixlore.dev>
References: <45700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45700#issuecomment-416533763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45700&attempt_id=4044fc69-5225-4d7f-8851-87bcf1d88f62)

Attempted: quassel-webserver

Partial log (click to expand)
```
npm ERR! bufferutil@2.0.1 install: `prebuild-install || node-gyp rebuild`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the bufferutil@2.0.1 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-node-quassel-webserver-2.2.8.drv-0/.npm/_logs/2018-08-28T10_34_01_324Z-debug.log
builder for '/nix/store/hdmp78b4krsag4hv5sx5nqs7k60nr6f6-node-quassel-webserver-2.2.8.drv' failed with exit code 1
error: build of '/nix/store/hdmp78b4krsag4hv5sx5nqs7k60nr6f6-node-quassel-webserver-2.2.8.drv' failed
```
