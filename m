From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add /usr/include to buildFHSEnv?
Date: Tue, 06 Oct 2015 10:32:28 +0000
Message-ID: <10184.c145817030@nixpkgs.nixlore.dev>
In-Reply-To: <10184@nixpkgs.nixlore.dev>
References: <10184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10184#issuecomment-145817030
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self (and others): "bitbake qemu-native" still fails using Yocto under this chroot, but perl-native (and all other deps I've had to build) succeed. Just use qemu from nix, set ASSUME_PROVIDED+="qemu-native" in local.conf and be happy :-)
