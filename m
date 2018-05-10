From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slang: 2.3.1a -> 2.3.2
Date: Thu, 10 May 2018 05:46:54 +0000
Message-ID: <40274.c387958455@nixpkgs.nixlore.dev>
In-Reply-To: <40274@nixpkgs.nixlore.dev>
References: <40274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40274#issuecomment-387958455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40274&attempt_id=d9bd72ef-7c2e-4ae5-a59f-50b2404fc4cb)

Attempted: mc, slang

Partial log (click to expand)
```
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/image.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/sound.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/video.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/doc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/misc.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/text.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/libexec/mc/ext.d/web.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20/etc/mc/edit.indent.rc: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/qiyvdl16v5xqw22017v9r841hpddm115-mc-4.8.20...
```
