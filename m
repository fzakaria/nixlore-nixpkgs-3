From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-machine-kvm: 0.8.2 -> 0.10.0, docker-machine-kvm2: use minikube source
Date: Sat, 20 Oct 2018 20:02:33 +0000
Message-ID: <48758.c431613734@nixpkgs.nixlore.dev>
In-Reply-To: <48758@nixpkgs.nixlore.dev>
References: <48758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48758#issuecomment-431613734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48758&attempt_id=01365641-ca25-4d84-a21a-613672205a80)

Attempted: docker-machine-kvm, docker-machine-kvm2

Partial log (click to expand)
```
copying path '/nix/store/53ir3jkprmyv55qnj4jswva2p6w5dm9g-gnutls-3.5.10' from 'https://cache.nixos.org'...
copying path '/nix/store/jp94whv3jwvq9ihdnd3gb7zjqj26a7w1-nettle-3.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/48n841pksyhra05mzixpyhd9jvp8cmmc-yajl-2.1.0.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/wz9a3vabvyz9bf52jh2ik7krlzgd1cvq-gnutls-3.5.10-bin' from 'https://cache.nixos.org'...
building '/nix/store/p7zc9xmkkk121n5f2jd85gljwmzdgwzq-clang.drv'...
/nix/store/29n15888jcw0siy31krv5cqm7s477c7g-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
building '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv'...
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin/setup: fork: retry: Resource temporarily unavailable
error (ignored): unable to fork: Resource temporarily unavailable
error: unable to fork: Resource temporarily unavailable
```
