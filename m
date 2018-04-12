From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: enable xcbuild on darwin
Date: Thu, 12 Apr 2018 22:23:09 +0000
Message-ID: <38876.c380962500@nixpkgs.nixlore.dev>
In-Reply-To: <38876@nixpkgs.nixlore.dev>
References: <38876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38876#issuecomment-380962500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38876&attempt_id=14e1e327-e8df-40d1-bdd0-e04df1251b23)

Attempted: pinentry_mac

Partial log (click to expand)
```

Touch /private/tmp/nix-build-pinentry-mac-0.9.4.drv-0/source/Products/Release/pinentry-mac.app
    cd /private/tmp/nix-build-pinentry-mac-0.9.4.drv-0/source
    /usr/bin/touch -c /private/tmp/nix-build-pinentry-mac-0.9.4.drv-0/source/Products/Release/pinentry-mac.app

** BUILD SUCCEEDED **
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kmq75d1jrisrq8gi0d035l7apnm9w304-pinentry-mac-0.9.4
```
