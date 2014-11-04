From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_new_packages_=E2=80=93_libtomcrypt_and_stoken?=
Date: Tue, 04 Nov 2014 09:59:20 +0000
Message-ID: <4534.c61616932@nixpkgs.nixlore.dev>
In-Reply-To: <4534@nixpkgs.nixlore.dev>
References: <4534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4534#issuecomment-61616932
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to build stoken:

```
  CCLD     libstoken.la
/nix/store/ycmsiznf2484vbjwmj57jdy2ncyrj7fj-binutils-2.23.1/bin/ld:./libstoken.map: file format not recognized; treating as linker script
/nix/store/ycmsiznf2484vbjwmj57jdy2ncyrj7fj-binutils-2.23.1/bin/ld:./libstoken.map:1: syntax error
collect2: error: ld returned 1 exit status
make[1]: *** [libstoken.la] Error 1
make[1]: Leaving directory `/tmp/nix-build-stoken-0.6.drv-0/stoken-0.6'
[q[qmake: *** [all] Error 2
[q[q[qbuilder for `/nix/store/iqbmfkix3yykfmiqyxim94b9j1k7w5pv-stoken-0.6.drv' failed with exit code 2
error: build of `/nix/store/iqbmfkix3yykfmiqyxim94b9j1k7w5pv-stoken-0.6.drv' failed
```
