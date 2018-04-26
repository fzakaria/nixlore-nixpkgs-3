From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Thu, 26 Apr 2018 18:36:46 +0000
Message-ID: <39506.c384746872@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-384746872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39506&attempt_id=11373901-9928-4a06-89d6-0974a2933a1d)

Attempted: strongswan

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/lib  /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/libexec  /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/bin  /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/sbin
patching script interpreter paths in /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2
/nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2...
moving /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/sbin/* to /nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2/bin
/nix/store/rq9n923wf6r2jbm1j1hc27f7wfz36r66-strongswan-5.6.2
```
