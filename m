From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfortran: don't enable Objective-C{,++} on darwin
Date: Wed, 10 Oct 2018 23:01:53 +0000
Message-ID: <48184.c428761934@nixpkgs.nixlore.dev>
In-Reply-To: <48184@nixpkgs.nixlore.dev>
References: <48184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48184#issuecomment-428761934
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48184&attempt_id=28033a27-f0ea-48b0-9df7-d6429477b471)

Attempted: gfortran

Partial log (click to expand)
```
  /nix/store/vlh8gaksfk6b6hjmqc9fx0l8qxplxd60-gfortran-7.3.0-lib
  /nix/store/w0j91ymm8wwg5xj876n1mscf0k8h0r5y-gfortran-7.3.0
  /nix/store/wkn7b37wwr1ggjmaq0f8jng69vy9j812-isl-0.17.1
copying path '/nix/store/kc37dpdfyi45y0idbvxx0739in3mzddb-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/vlh8gaksfk6b6hjmqc9fx0l8qxplxd60-gfortran-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/wkn7b37wwr1ggjmaq0f8jng69vy9j812-isl-0.17.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jkqdcpjshlna25v0xr6yqn9iznqwqq86-libmpc-1.1.0' from 'https://cache.nixos.org'...
copying path '/nix/store/w0j91ymm8wwg5xj876n1mscf0k8h0r5y-gfortran-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c03cy48jaqxg4la2cy2gcgkvzccg5crk-gfortran-wrapper-7.3.0' from 'https://cache.nixos.org'...
/nix/store/c03cy48jaqxg4la2cy2gcgkvzccg5crk-gfortran-wrapper-7.3.0
```
