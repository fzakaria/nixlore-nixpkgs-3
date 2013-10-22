From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: update to latest version
Date: Tue, 22 Oct 2013 17:23:20 +0000
Message-ID: <1111.c26823336@nixpkgs.nixlore.dev>
In-Reply-To: <1111@nixpkgs.nixlore.dev>
References: <1111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1111#issuecomment-26823336
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time trying spotify on NixOS (using this updated version):

```
$ nix-build -A spotify
/nix/store/yx05s6irqil8a24ilyvjvhnjljmm8f15-spotify-0.9.4.183

$ ./result/bin/spotify 
/nix/store/yx05s6irqil8a24ilyvjvhnjljmm8f15-spotify-0.9.4.183/bin/.spotify-wrapped: error while loading shared libraries: libcef.so: cannot open shared object file: No such file or directory
```

Any ideas?
