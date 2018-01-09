From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tomcat{7,8,85,9} fixes for CVE-201712617 & tomcat9 stable bump
Date: Tue, 09 Jan 2018 00:29:06 +0000
Message-ID: <33631.r87384081@nixpkgs.nixlore.dev>
In-Reply-To: <33631@nixpkgs.nixlore.dev>
References: <33631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33631#pullrequestreview-87384081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
builder for ‘/nix/store/g8glrs3mwkfds4l9f3y85ja86ybpc2fa-apache-tomcat-8.0.47.tar.gz.drv’ failed with exit code 254
builder for ‘/nix/store/inllrddq6pcn2yi3p6jqqr0niyqmicya-apache-tomcat-8.5.23.tar.gz.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/hzv4phn797888ad0xq8sd1iym8yvhrbs-apache-tomcat-7.0.82.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hxvnkd090yqr34qxbhnz7ysxac6dfxki-apache-tomcat-8.0.47.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0ay95cbb8qlpgyqs3vx5z3g0ln67xs9k-apache-tomcat-8.5.23.drv’: 1 dependencies couldn't be built
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
/nix/store/zsn4rc9p48hsq6a53357fmk314b0ahg4-stdenv-darwin/setup: fork: Operation not permitted
builder for ‘/nix/store/mfyd3pcq8v2frmgc1pfq2563idz04bik-apache-tomcat-9.0.2.tar.gz.drv’ failed with exit code 254
cannot build derivation ‘/nix/store/r19rad26b3ybf4vx3mp8xni0sb77gpan-apache-tomcat-9.0.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/0ay95cbb8qlpgyqs3vx5z3g0ln67xs9k-apache-tomcat-8.5.23.drv’, ‘/nix/store/hxvnkd090yqr34qxbhnz7ysxac6dfxki-apache-tomcat-8.0.47.drv’, ‘/nix/store/hzv4phn797888ad0xq8sd1iym8yvhrbs-apache-tomcat-7.0.82.drv’, ‘/nix/store/r19rad26b3ybf4vx3mp8xni0sb77gpan-apache-tomcat-9.0.2.drv’ failed
```
