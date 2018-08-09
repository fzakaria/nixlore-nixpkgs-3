From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutelyst: 2.4.1 -> 2.5.1
Date: Thu, 09 Aug 2018 07:10:03 +0000
Message-ID: <44790.c411659798@nixpkgs.nixlore.dev>
In-Reply-To: <44790@nixpkgs.nixlore.dev>
References: <44790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44790#issuecomment-411659798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44790&attempt_id=45fb0a9e-23af-43d4-a625-6363621e043d)

Attempted: virtlyst

Partial log (click to expand)
```
  libQt5Network.so.5 -> found: /nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib/libQt5Network.so.5
  libQt5Sql.so.5 -> found: /nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib/libQt5Sql.so.5
  libQt5Xml.so.5 -> found: /nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib/libQt5Xml.so.5
  libvirt.so.0 -> found: /nix/store/3hs0vp6giy2rhhkzy0z505v9frwdcqdb-libvirt-4.6.0/lib/libvirt.so.0
  libQt5Core.so.5 -> found: /nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib/libQt5Core.so.5
  libstdc++.so.6 -> found: /nix/store/n7nmka8dhv73apskrvm316zjvy2rkiwz-gcc-7.3.0-lib/lib/libstdc++.so.6
  libGrantlee_Templates.so.5 -> found: /nix/store/lr0nm37mr8f6xf1gvy5zm9g60nyrygl0-grantlee-5.1.0/lib/libGrantlee_Templates.so.5
setting RPATH to: /nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib:/nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib:/nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib:/nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib:/nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib:/nix/store/k77kw66kijnraw31vkxb05i6j7bnwp39-cutelyst-2.5.1/lib:/nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib:/nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib:/nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib:/nix/store/3hs0vp6giy2rhhkzy0z505v9frwdcqdb-libvirt-4.6.0/lib:/nix/store/6yk9ifydaarnwbplfn5hd5s35h4lqi0j-qtbase-5.11.1/lib:/nix/store/n7nmka8dhv73apskrvm316zjvy2rkiwz-gcc-7.3.0-lib/lib:/nix/store/lr0nm37mr8f6xf1gvy5zm9g60nyrygl0-grantlee-5.1.0/lib
postPatchMkspecs
/nix/store/grm1izz1nswh1wax28d68asnkcp0mw84-virtlyst-1.1.0
```
