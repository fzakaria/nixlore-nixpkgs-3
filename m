From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nspr doesn't cross compile
Date: Tue, 20 Nov 2018 00:09:40 +0000
Message-ID: <50656.c440088251@nixpkgs.nixlore.dev>
In-Reply-To: <50656@nixpkgs.nixlore.dev>
References: <50656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50656#issuecomment-440088251
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  HOST_CC = "${buildPackages.stdenv.cc}/bin/gcc";
  depsBuildBuild = [ buildPackages.stdenv.cc ];
```

fixes this, I'll do PR tmrrw again, Im tired atm.
