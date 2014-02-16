From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 27 and nss 3.15.4
Date: Sun, 16 Feb 2014 13:09:26 +0000
Message-ID: <1699.c35196282@nixpkgs.nixlore.dev>
In-Reply-To: <1699@nixpkgs.nixlore.dev>
References: <1699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1699#issuecomment-35196282
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefox/xulrunner broke again. From http://hydra.nixos.org/build/9089620/nixlog/1/tail-reload:

```
make[3]: *** No rule to make target `/tmp/nix-build-xulrunner-27.0.drv-0/objdir/dist/sdk/bin/header.py', needed by `DictionaryHelpers.cpp'. 
```

Disable parallel build?
