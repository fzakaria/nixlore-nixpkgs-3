From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mc: 4.8.20 -> 4.8.21
Date: Tue, 05 Jun 2018 20:37:13 +0000
Message-ID: <41496.c394851661@nixpkgs.nixlore.dev>
In-Reply-To: <41496@nixpkgs.nixlore.dev>
References: <41496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41496#issuecomment-394851661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41496&attempt_id=75527c6e-1916-4038-864e-1685f69926cb)

Attempted: mc

Partial log (click to expand)
```
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/audio: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/u7z: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/trpm: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/rpm: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/patchsetfs: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/gitfs+: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/changesetfs: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21/libexec/mc/extfs.d/bpp: interpreter directive changed from " /bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21...
/nix/store/8j792gmdiv0xvriw4yrj8p7llaj7fw3b-mc-4.8.21
```
