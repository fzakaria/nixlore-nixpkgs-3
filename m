From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tomcat{7,8,85,9} fixes for CVE-201712617 & tomcat9 stable bump
Date: Tue, 09 Jan 2018 00:29:23 +0000
Message-ID: <33631.r87384129@nixpkgs.nixlore.dev>
In-Reply-To: <33631@nixpkgs.nixlore.dev>
References: <33631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33631#pullrequestreview-87384129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
/nix/store/8rv5gi7fvs0v74gk2yj3ix5b4rvxpdab-apache-tomcat-9.0.2/bin/daemon.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nkq0n2m4shlbdvdq0qijib5zyzgmn0vq-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-apache-tomcat-9.0.2.drv-0 in /nix/store/8rv5gi7fvs0v74gk2yj3ix5b4rvxpdab-apache-tomcat-9.0.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/5lih3zgbblfxkj3s0ygjb56idva6bywc-apache-tomcat-9.0.2-webapps
strip is /nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/5lih3zgbblfxkj3s0ygjb56idva6bywc-apache-tomcat-9.0.2-webapps
checking for references to /tmp/nix-build-apache-tomcat-9.0.2.drv-0 in /nix/store/5lih3zgbblfxkj3s0ygjb56idva6bywc-apache-tomcat-9.0.2-webapps...
/nix/store/118w9iv33fpn5c1y9wny7hischq44pxp-apache-tomcat-7.0.82
/nix/store/5fdb9swii07x8xmadfvn10bxki9lil80-apache-tomcat-8.0.47
/nix/store/fs524bjm3krcx5wqgnsinh28bdd40nxq-apache-tomcat-8.5.23
/nix/store/8rv5gi7fvs0v74gk2yj3ix5b4rvxpdab-apache-tomcat-9.0.2
```
