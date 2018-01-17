From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.extfat-nofuse: fix libelf dependency
Date: Wed, 17 Jan 2018 02:00:32 +0000
Message-ID: <33963.r89309614@nixpkgs.nixlore.dev>
In-Reply-To: <33963@nixpkgs.nixlore.dev>
References: <33963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33963#pullrequestreview-89309614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gpjzjdkqy4bklrf0x9582zid58pda4ay-exfat-nofuse-2017-06-19-4.14.13
shrinking /nix/store/gpjzjdkqy4bklrf0x9582zid58pda4ay-exfat-nofuse-2017-06-19-4.14.13/lib/modules/4.14.13/kernel/fs/exfat/exfat.ko
wrong ELF type
stripping (with flags -S) in /nix/store/gpjzjdkqy4bklrf0x9582zid58pda4ay-exfat-nofuse-2017-06-19-4.14.13/lib 
patching script interpreter paths in /nix/store/gpjzjdkqy4bklrf0x9582zid58pda4ay-exfat-nofuse-2017-06-19-4.14.13
checking for references to /tmp/nix-build-exfat-nofuse-2017-06-19-4.14.13.drv-0 in /nix/store/gpjzjdkqy4bklrf0x9582zid58pda4ay-exfat-nofuse-2017-06-19-4.14.13...
wrong ELF type
/nix/store/gpjzjdkqy4bklrf0x9582zid58pda4ay-exfat-nofuse-2017-06-19-4.14.13
/nix/store/7k6sn486nkd8fnf3z8clznvng2l3m4z3-exfat-nofuse-2017-06-19-4.4.111
```
