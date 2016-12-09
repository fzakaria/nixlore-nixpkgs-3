From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nghttp2: 1.16.1 -> 1.17.0
Date: Fri, 09 Dec 2016 23:47:50 +0000
Message-ID: <21029.c266154692@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029#issuecomment-266154692
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-build --expr 'with import <nixpkgs> {}; callPackage ./localnixpkgs/pkgs/development/libraries/nghttp2/default.nix {}'`
was successful and created the derivation /nix/store/1r7qclqb7rbl16hdlmbw0ijpa1vznl61-nghttp2-1.17.0

`$ nix-build --expr 'with import <nixpkgs> {}; callPackage ../localnixpkgs/pkgs/development/libraries/nghttp2/default.nix { openssl=pkgs.openssl_1_1_0; libxml2=pkgs.limxml2; jansson=pkgs.jansson; jemalloc=pkgs.jemalloc; }'`
was successful and created the derivation /nix/store/ybnfgsa5f27l6clmbfccj4a5a2s70ks0-nghttp2-1.17.0

Building on 16.09-small

> $ nixos-version
> 16.09.1240.c43a79e (Flounder)
