From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] terraform: Wrap PATH of propagatedBuildInputs
Date: Wed, 28 Mar 2018 00:55:36 +0000
Message-ID: <37861.c376723667@nixpkgs.nixlore.dev>
In-Reply-To: <37861@nixpkgs.nixlore.dev>
References: <37861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37861#issuecomment-376723667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37861&attempt_id=5335e49a-9cc7-4899-b3d5-8ba561e9c0c3)

Attempted: terraform

Partial log (click to expand)
```
cannot build derivation '/nix/store/zy8js09gma1q7lvvnz6lv2j6cwbrfqh4-python2.7-pytest-xdist-1.22.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/bjahk71667zfrjjxkpd2j48r24rj2hhy-mercurial-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/a5six6mdihiq9n4cz6sqpsrdjdm26ic4-python2.7-hypothesis-3.45.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/rkfk7d32p3h87ydv6nnfvhls72xh6gdq-python2.7-cryptography-2.1.4.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/jlvvgi10w24g3pb1alvdciq7kdfipj53-python2.7-paramiko-2.1.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/j90j2mvc1xj3cjc6jx37sd44pda7c3j4-bazaar-2.7.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jzrc0m2zh1z65piphs13mvhf8lydx1dd-go-1.9.4.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/n6czxv2vcyrfh9w0kqb88f78gcr9fal3-govers-20150109-3b5f175.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/19qpl68wq2pfq4l35cjrra40r237hcwn-terraform-0.11.4.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/19qpl68wq2pfq4l35cjrra40r237hcwn-terraform-0.11.4.drv' failed
```
