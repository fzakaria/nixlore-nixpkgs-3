From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd,dtools,dub: 2.079.0 -> 2.079.1
Date: Thu, 24 May 2018 07:16:39 +0000
Message-ID: <41008.c391613907@nixpkgs.nixlore.dev>
In-Reply-To: <41008@nixpkgs.nixlore.dev>
References: <41008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41008#issuecomment-391613907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41008&attempt_id=e6c2da92-cf3d-425e-8f31-802c7dddbffd)

Attempted: dmd, dub, dtools

Partial log (click to expand)
```
make: *** [Makefile:275: test_results/d_do_test] Error 255
make: Leaving directory '/private/tmp/nix-build-dmdBuild-2.079.1.drv-0/dmd/test'
builder for '/nix/store/my9b77hf78p1wfwc07aj7q5fnqxsgj7i-dmdBuild-2.079.1.drv' failed with exit code 2
cannot build derivation '/nix/store/5kajnlhxd8zjsbgzfnig495qp6v5zc7k-phobosUnittests-2.079.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d5gfsrl6bn8ar48airlsisrdh3lhggv2-dmd-2.079.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8bb4knaxa0cvx0aqkym4qzvg03wa6k4k-dtools-2.079.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x0kh15m0r8xhn7gxy8284z6dd3jpmnj0-dubBuild-1.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c89dyr3hjhhfyvpwcssac2rnl7khibc1-dubUnittests-1.8.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0hvm7yvyqir978hwl8z9ikki0l49061w-dub-1.8.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0hvm7yvyqir978hwl8z9ikki0l49061w-dub-1.8.1.drv', '/nix/store/8bb4knaxa0cvx0aqkym4qzvg03wa6k4k-dtools-2.079.1.drv', '/nix/store/d5gfsrl6bn8ar48airlsisrdh3lhggv2-dmd-2.079.1.drv' failed
```
