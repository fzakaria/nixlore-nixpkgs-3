From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: init at 0.6
Date: Mon, 25 Jun 2018 19:36:24 +0000
Message-ID: <42582.c400069973@nixpkgs.nixlore.dev>
In-Reply-To: <42582@nixpkgs.nixlore.dev>
References: <42582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42582#issuecomment-400069973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42582&attempt_id=ee00b7ff-5e85-4c88-8654-0fc5d90d86f2)

Attempted: clightning

Partial log (click to expand)
```
shrinking /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/libexec/c-lightning/lightning_hsmd
shrinking /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/libexec/c-lightning/lightning_gossipd
shrinking /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/bin/lightning-cli
shrinking /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/bin/lightningd
gzipping man pages under /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/libexec  /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6/bin
patching script interpreter paths in /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6
checking for references to /build in /nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6...
/nix/store/gz014wsdkpk9g9l34v1kj6wkr6yh8pil-clightning-0.6
```
