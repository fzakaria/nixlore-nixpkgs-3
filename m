From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: add xkeyboard-config dependency
Date: Thu, 17 May 2018 17:36:31 +0000
Message-ID: <40690.c389948360@nixpkgs.nixlore.dev>
In-Reply-To: <40690@nixpkgs.nixlore.dev>
References: <40690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40690#issuecomment-389948360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40690&attempt_id=a7a309d1-a83c-4e5c-9ab7-11163be7019a)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
shrinking /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/lib/enlightenment/modules/syscon/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/lib/enlightenment/modules/conf/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/lib/enlightenment/modules/xkbswitch/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/lib/enlightenment/modules/vkbd/linux-gnu-x86_64-0.22/module.so
shrinking /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/lib/enlightenment/modules/conf_performance/linux-gnu-x86_64-0.22/module.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/lib  /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/bin
patching script interpreter paths in /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3
/nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3/bin/enlightenment_remote: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/iz3k4sl16iaq1rhwfhfjwl04faafvmza-enlightenment-0.22.3...
```
