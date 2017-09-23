From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: amdgpu-pro update
Date: Sat, 23 Sep 2017 15:06:13 +0000
Message-ID: <29698.c331641444@nixpkgs.nixlore.dev>
In-Reply-To: <29698@nixpkgs.nixlore.dev>
References: <29698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29698#issuecomment-331641444
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An error message I got during installation
```
gzipping man pages under /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16/share/man/
stripping (with flags -S) in /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16/lib  /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16/bin
patching script interpreter paths in /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16
/nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16/bin/amdgpu-pro-px: interpreter directive changed from "/bin/bash" to "/nix/store/m2yxakijvp9db943qf8a0qbchyyg3dsn-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-amdgpu-pro-17.30-4.10.16.drv-0 in /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16...
Can't open /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16/lib/libgbm_amdgpu.so.1.0.0: No such file or directory.
Can't open /nix/store/mip7237f50sxmqxf78hdc1s228bvwfw1-amdgpu-pro-17.30-4.10.16/lib/libkms_amdgpu.so.1.0.0: No such file or directory.
building path(s) ‘/nix/store/jp05d74byxpdk11b1164zs06xr9gyd8y-firmware’
```

I don't know if it's important but I thought I paste it here before rebooting.
