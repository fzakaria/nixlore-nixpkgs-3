From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaUtils: 1.1.5 -> 1.1.6
Date: Thu, 03 May 2018 04:32:01 +0000
Message-ID: <39905.c386188970@nixpkgs.nixlore.dev>
In-Reply-To: <39905@nixpkgs.nixlore.dev>
References: <39905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39905#issuecomment-386188970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39905&attempt_id=06d3985d-d4b6-4fe9-8312-eb98c78d3490)

Attempted: alsaUtils

Partial log (click to expand)
```
gzipping man pages under /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/lib  /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/bin  /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/sbin
patching script interpreter paths in /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6
/nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/sbin/alsabat-test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/sbin/alsaconf: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
/nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/sbin/alsa-info.sh: interpreter directive changed from "/bin/bash" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6...
moving /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/sbin/* to /nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6/bin
/nix/store/y6agqsnpbdcs7zfplmwhhai2aw0590jd-alsa-utils-1.1.6
```
