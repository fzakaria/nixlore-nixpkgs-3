From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Fri, 04 Dec 2015 19:41:49 +0000
Message-ID: <11467.c162063033@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-162063033
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 

```
$ nix-build -A mesa_noglu
/nix/store/h3ywnkhxdrbgqzdl7bp5sj8i9aa2m232-mesa-noglu-11.0.5

$ nix-build -A mesa_drivers
/nix/store/8ajx9qy0wmjxkr8034k4apdr0mi5r9xh-mesa-noglu-11.0.5-drivers

$ nix-store -qR /nix/store/8ajx9qy0wmjxkr8034k4apdr0mi5r9xh-mesa-noglu-11.0.5-drivers|grep mesa
/nix/store/3s22ks02pqd2s1kgi9lbyjnc8arrjndc-mesa-noglu-11.0.5
```

I wouldn't say that's the issue though
