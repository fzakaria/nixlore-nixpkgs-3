From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Wed, 01 Jun 2016 18:32:03 +0000
Message-ID: <15589.c223083936@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589#issuecomment-223083936
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is my error:
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/pckvq4z0k27jcy02l29b516mxamm1m1p-nixos-manual.drv
  /nix/store/iz7w91bnclfw24xa29jq9z8vndqbwrwd-nixos-help.drv
  /nix/store/g0i2k68iv25q0rdmwijmbk76v1bjvcpc-system-path.drv
  /nix/store/wlaiqi2wrgznf9qny6l1fcf5fr7qgw9p-dbus-conf.drv
  /nix/store/9xqyppl6s1qzhavwx788vbpf0ij9i0in-unit-dbus.service.drv
  /nix/store/jrvqnplw6ahfnfc9hzla4h36gnb4ln0w-unit-polkit.service.drv
  /nix/store/7d47y7k1jlz5ipap2z1bybpczywxd062-system-units.drv
  /nix/store/p3ah67vgbhyj1f79d6s1bwnlnvij857z-xsession.drv
  /nix/store/lm2knq5l6yx28119z7p4fygw6nl2nprg-desktops.drv
  /nix/store/ihbgkvn5bs9p718vwn3kcbmw16zszxmg-lightdm.conf.drv
  /nix/store/rrl0w2lsgdl01ykgjfncnrr58bfpcpdc-etc.drv
  /nix/store/zsabzhw5q5gd9vmx2w55sbq2i8wcr6aw-nixos-system-kobor-16.09.git.4ac191d.drv
building path(s) ‘/nix/store/9lgxl7ajb8rgzvgvgpp2fzlrcr0fx504-nixos-manual’
manual.xml:7: element info: Relax-NG validity error : Did not expect element info there
manual.xml:15: element para: Relax-NG validity error : Did not expect element para there
manual.xml:19: element para: Relax-NG validity error : Element preface has extra content: para
manual.xml:7: element info: Relax-NG validity error : Element book has extra content: info
manual.xml fails to validate
builder for ‘/nix/store/pckvq4z0k27jcy02l29b516mxamm1m1p-nixos-manual.drv’ failed with exit code 3
cannot build derivation ‘/nix/store/g0i2k68iv25q0rdmwijmbk76v1bjvcpc-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zsabzhw5q5gd9vmx2w55sbq2i8wcr6aw-nixos-system-kobor-16.09.git.4ac191d.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zsabzhw5q5gd9vmx2w55sbq2i8wcr6aw-nixos-system-kobor-16.09.git.4ac191d.drv’ failed
sudo nixos-rebuild boot -j 1 -I nixpkgs=. --show-trace  5.30s user 0.41s system 85% cpu 6.682 total
100 bali@kobor ~/github/nixpkgs (git)-[test] %
