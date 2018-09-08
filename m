From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Sat, 08 Sep 2018 22:37:39 +0000
Message-ID: <29478.c419677375@nixpkgs.nixlore.dev>
In-Reply-To: <29478@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#issuecomment-419677375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.29478&attempt_id=f6369c42-4e5b-4bd8-b68e-cb1c49672676)

Attempted: roswell

Partial log (click to expand)
```
gzipping man pages under /nix/store/zhyycjw85kwva4l0a4hv5crsbzn9qpqj-roswell-17.9.10.82/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zhyycjw85kwva4l0a4hv5crsbzn9qpqj-roswell-17.9.10.82/bin
patching script interpreter paths in /nix/store/zhyycjw85kwva4l0a4hv5crsbzn9qpqj-roswell-17.9.10.82
checking for references to /build in /nix/store/zhyycjw85kwva4l0a4hv5crsbzn9qpqj-roswell-17.9.10.82...
building '/nix/store/v1lihg2jknj031hinnxmsvnq9sjcf9ch-roswell-17.9.10.82-fhs-env-fhs.drv'...
building '/nix/store/krbf7b112fb3s669q7c7m6zwdxdgbfb6-roswell-17.9.10.82-fhs-env-init.drv'...
building '/nix/store/qdzrnzgszfrhx17ghhyrgbk46w3agx9r-roswell-17.9.10.82-fhs-env.drv'...
building '/nix/store/qiphhsadzqcwpx55svhxd7n75s4dq76a-roswell-17.9.10.82.drv'...
/nix/store/7l7zb614424w24m6y07zk4f9zsr6hyk9-roswell-17.9.10.82
```
