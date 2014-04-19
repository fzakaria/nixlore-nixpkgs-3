From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add rakudo & rakudo-star
Date: Sat, 19 Apr 2014 10:54:14 +0000
Message-ID: <2054.c40866628@nixpkgs.nixlore.dev>
In-Reply-To: <2054@nixpkgs.nixlore.dev>
References: <2054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2054#issuecomment-40866628
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails also for me 

```
building /nix/store/y3xsz63fdihk0iwxl6irbxg3wg3s6bbf-rakudo-2014.03.01
unpacking sources
unpacking source archive /nix/store/8dzfklbwkwiggrnh0brnwsxyhcpp8avc-2014.03.01.tar.gz
source root is rakudo-2014.03.01
patching sources
configuring
grep: perl: No such file or directory
grep: perl: No such file or directory
configure flags: --prefix=/nix/store/y3xsz63fdihk0iwxl6irbxg3wg3s6bbf-rakudo-2014.03.01 --gen-nqp --gen-parrot --backends=jvm,parrot,moar --gen-moar 
sh: /nix/store/y3xsz63fdihk0iwxl6irbxg3wg3s6bbf-rakudo-2014.03.01/bin/parrot: No such file or directory
Cloning into 'nqp'...
fatal: unable to access 'https://github.com/perl6/nqp.git/': Couldn't resolve host 'github.com'
Command failed (status 32768): git clone https://github.com/perl6/nqp.git nqp
builder for `/nix/store/zm901vmh9m6m53yhdpd26i84xrgxy76k-rakudo-2014.03.01.drv' failed with exit code 2
error: build of `/nix/store/zm901vmh9m6m53yhdpd26i84xrgxy76k-rakudo-2014.03.01.drv' failed
```
