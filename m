From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: 1.10.2 -> 1.10.3
Date: Thu, 14 Jun 2018 21:13:21 +0000
Message-ID: <42018.c397440173@nixpkgs.nixlore.dev>
In-Reply-To: <42018@nixpkgs.nixlore.dev>
References: <42018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42018#issuecomment-397440173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42018&attempt_id=b32b9117-f488-46ea-8d9c-6927fea2c7a3)

Attempted: go

Partial log (click to expand)
```
cannot build derivation '/nix/store/wcaaa26mppn8ka11kjnxb0zr4b0y1z14-python2.7-cryptography-2.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/97q8wyyjlxlv9hl0cgq7rvnyxmqb3c8s-python2.7-paramiko-2.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3w4cj55jcn10bc6wckzk3f2yg56k0362-python2.7-pyOpenSSL-17.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8vi0jvnkv4zwjgcsvay87paypqkh72fa-bazaar-2.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gssp39qzw14v2csxxy4j8b7r59awrsf3-python2.7-urllib3-1.22.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/186bjb4wpy2g9fq0ig1k8wjykp4a5b0x-python2.7-dulwich-0.19.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fbb8alwbdkrhr621pa19mnxdfvifbmcv-python2.7-hg-git-0.8.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gpvm1sn88wwfh09zfjqk0w3cdrjjavxk-mercurial-4.5.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pcj0mhkjndn3pxddn2w1jnp6gr9mfy6n-go-1.10.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/pcj0mhkjndn3pxddn2w1jnp6gr9mfy6n-go-1.10.3.drv' failed
```
