From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgrest: dontCheck
Date: Sat, 04 Feb 2017 07:27:59 +0000
Message-ID: <22407.c277425758@nixpkgs.nixlore.dev>
In-Reply-To: <22407@nixpkgs.nixlore.dev>
References: <22407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22407#issuecomment-277425758
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 

```
haddock: internal error: spliceURL UnhelpfulSpan
CallStack (from HasCallStack):
  error, called at utils/haddock/haddock-api/src/Haddock/Backends/Xhtml/Utils.hs:79:9in main:Haddock.Backends.Xhtml.Utils
builder for ‘/nix/store/w18c5p4ijp3s6j14sfh08k21kq2gh1sv-swagger2-2.1.3.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/drgphpf5c8la2c34w3h1f0xaf0w38ypv-postgrest-0.4.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/drgphpf5c8la2c34w3h1f0xaf0w38ypv-postgrest-0.4.0.0.drv’ failed
```
