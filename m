From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-size: glfw3 fails to build
Date: Wed, 13 Apr 2016 16:56:30 +0000
Message-ID: <12857.c209544539@nixpkgs.nixlore.dev>
In-Reply-To: <12857@nixpkgs.nixlore.dev>
References: <12857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12857#issuecomment-209544539
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
NIX_LDFLAGS="-L${stdenv.libc.cc.out}/lib";
```

fixes this for now. Pushed.
