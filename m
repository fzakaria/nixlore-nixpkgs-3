From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.5 -> 5.1.6 (18.03)
Date: Tue, 28 Aug 2018 16:21:15 +0000
Message-ID: <45711.c416649754@nixpkgs.nixlore.dev>
In-Reply-To: <45711@nixpkgs.nixlore.dev>
References: <45711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45711#issuecomment-416649754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45711&attempt_id=48332716-3081-4922-827d-d631fb2c470e)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6
shrinking /nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6/dbeaver/dbeaver
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6/bin
patching script interpreter paths in /nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6
checking for references to /build in /nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6...
/nix/store/pv68aw0ck5871xr6s654jzxnvb3zkxsm-dbeaver-ce-5.1.6
```
