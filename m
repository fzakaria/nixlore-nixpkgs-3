From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openssl should not have runtime dependency on perl
Date: Fri, 02 Oct 2015 23:41:28 +0000
Message-ID: <6763.c145184053@nixpkgs.nixlore.dev>
In-Reply-To: <6763@nixpkgs.nixlore.dev>
References: <6763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6763#issuecomment-145184053
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, looks good now 

```
$ nix-store -qR /nix/store/3pp90k06zpfv52yn1k2w1yffg93rn8m1-openssl-1.0.1p
/nix/store/3f16d9vkd4bg9d8jfd7n73znm6v6j1d1-linux-headers-3.12.32
/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21
/nix/store/3pp90k06zpfv52yn1k2w1yffg93rn8m1-openssl-1.0.1p
```
