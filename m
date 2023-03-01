From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl.bin depends on perl because of c_rehash
Date: Wed, 01 Mar 2023 17:22:27 +0000
Message-ID: <19965.c1450536731@nixpkgs.nixlore.dev>
In-Reply-To: <19965@nixpkgs.nixlore.dev>
References: <19965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19965#issuecomment-1450536731
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > replace the c_rehash script with a tiny shell script that invokes `openssl rehash "$@"`
> 
> Sounds amazing, want to make the PR?

might be relevant: https://github.com/vmware/photon/commit/875d985717579e0042e356cf59bd9d9190b36200#diff-d65f4e155b4acda25e9e4c7c87be1ee83a6537666e3a0f1c52a8bdbef2f0d507R8
