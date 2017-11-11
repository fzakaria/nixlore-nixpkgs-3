From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtom{crypt,math}: update to 1.18.0 and 1.0.1 resp.
Date: Sat, 11 Nov 2017 13:16:07 +0000
Message-ID: <31376.r75931676@nixpkgs.nixlore.dev>
In-Reply-To: <31376@nixpkgs.nixlore.dev>
References: <31376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31376#pullrequestreview-75931676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Success for system: x86_64-linux

```
install -d /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1/lib/pkgconfig
install -m 644 libtommath.pc /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1/lib/pkgconfig/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1
shrinking /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1/lib/libtommath.so.1.0.1
stripping (with flags -S) in /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1/lib 
patching script interpreter paths in /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1
checking for references to /tmp/nix-build-libtommath-1.0.1.drv-0 in /nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1...
/nix/store/gafkin44by9c85wvcjl7d158z5zlys13-libtommath-1.0.1
/nix/store/6h7zz5663dcmyrifm52qxm359b0ngabl-libtomcrypt-1.18.0
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
