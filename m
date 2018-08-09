From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutelyst: 2.4.1 -> 2.5.1
Date: Thu, 09 Aug 2018 06:47:25 +0000
Message-ID: <44790.c411654990@nixpkgs.nixlore.dev>
In-Reply-To: <44790@nixpkgs.nixlore.dev>
References: <44790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44790#issuecomment-411654990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44790&attempt_id=c0ab4f5a-29ff-406c-8995-07c0eb0ba755)

Attempted: virtlyst

Partial log (click to expand)
```
  libQt5Network.so.5 -> found: /nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib/libQt5Network.so.5
  libQt5Sql.so.5 -> found: /nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib/libQt5Sql.so.5
  libQt5Xml.so.5 -> found: /nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib/libQt5Xml.so.5
  libvirt.so.0 -> found: /nix/store/jxm7vdbf1j62lvac7wdsfj7r8fmaqc2p-libvirt-4.6.0/lib/libvirt.so.0
  libQt5Core.so.5 -> found: /nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib/libQt5Core.so.5
  libstdc++.so.6 -> found: /nix/store/zr3n4vx9l22z5fp7b1zv1awp94v6z2lz-gcc-7.3.0-lib/lib/libstdc++.so.6
  libGrantlee_Templates.so.5 -> found: /nix/store/1vg9pg1zaxrn219wjjslkd39wdnhyslx-grantlee-5.1.0/lib/libGrantlee_Templates.so.5
setting RPATH to: /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib:/nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib:/nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib:/nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib:/nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib:/nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib:/nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib:/nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib:/nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib:/nix/store/jxm7vdbf1j62lvac7wdsfj7r8fmaqc2p-libvirt-4.6.0/lib:/nix/store/3h9xcnlphm5hqszkm2fmlwnhzgigfznj-qtbase-5.11.1/lib:/nix/store/zr3n4vx9l22z5fp7b1zv1awp94v6z2lz-gcc-7.3.0-lib/lib:/nix/store/1vg9pg1zaxrn219wjjslkd39wdnhyslx-grantlee-5.1.0/lib
postPatchMkspecs
/nix/store/a3wdf2aci74klql0579siggsiqg5gvg0-virtlyst-1.1.0
```
