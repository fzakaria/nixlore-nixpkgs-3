From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Mon, 29 Jul 2013 08:55:03 +0000
Message-ID: <784.c21706876@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21706876
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to find any documentation about that flag, but I could not. Does anyone know which part of the boost build supports it?

```
/tmp/boost_1_54_0 $ ./bootstrap.sh --with-c++11
error: unrecognized option: --with-c++11
Try `./bootstrap.sh --help' for more information.

/tmp/boost_1_54_0 $ grep -R -- '--with-c++11' .

/tmp/boost_1_54_0 $ grep -R -- 'with-c++11' .

/tmp/boost_1_54_0 $ 
```
