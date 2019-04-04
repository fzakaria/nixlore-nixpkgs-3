From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Thu, 04 Apr 2019 09:42:40 +0000
Message-ID: <58950.c479827536@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-479827536
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c sages build system does some interesting stuff to configure the target system. Especially interesting is the part they do when they want to produce a "fat" (i.e. portable) binary:
https://github.com/sagemath/sage/blob/9db4320e485ed0aeae56d2c9dfc91fabe14659b1/build/pkgs/mpir/spkg-install#L209
