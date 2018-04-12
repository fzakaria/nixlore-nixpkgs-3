From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introducing NetBSD userland
Date: Thu, 12 Apr 2018 08:07:55 +0000
Message-ID: <38822.c380715897@nixpkgs.nixlore.dev>
In-Reply-To: <38822@nixpkgs.nixlore.dev>
References: <38822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38822#issuecomment-380715897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38822&attempt_id=8c56ca6b-3415-485d-a562-a57a25d8b455)

Attempted: cvs, musl

Partial log (click to expand)
```
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/share/cvs/contrib/sandbox_status: interpreter directive changed from " /bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/share/cvs/contrib/rcs2log: interpreter directive changed from " /bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/share/cvs/contrib/rcs-to-cvs: interpreter directive changed from " /bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/share/cvs/contrib/newcvsroot: interpreter directive changed from " /bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/share/cvs/contrib/debug_check_log: interpreter directive changed from "/bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/share/cvs/contrib/cvs2vendor: interpreter directive changed from " /bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13/bin/cvsbug: interpreter directive changed from " /bin/sh" to "/nix/store/y62frnmr1q5zfz1pwn08wvwc017mx7n3-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13...
/nix/store/z622zzf9dqnpabdhw9s1kpv13xi5p3m8-cvs-1.12.13
/nix/store/llikn8rpxjsks6jynjz2375xk1bzlfwh-musl-1.1.19
```
