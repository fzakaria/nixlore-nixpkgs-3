From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseeffects broken
Date: Sat, 02 Mar 2019 16:15:37 +0000
Message-ID: <56712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulseeffects depends on pyqt4 which does not build. Maybe we could build the plugin without pyqt4.

```
these derivations will be built:
  /nix/store/h6j015zk8h8p9xy2z64qki3r1j1zhpna-python2.7-PyQt-x11-gpl-4.12.drv
  /nix/store/bz3wrlp2wprl5bmm2d92x146i5v1sn1v-ffado-2.4.0.drv
  /nix/store/rsyxgadvf4il4rc86dd12mgf4sfkyl8q-jack2-1.9.12.drv
  /nix/store/nccxmq4nvv3fwcbaq0sjy6s81rxkr209-lsp-plugins-1.1.5.drv
  /nix/store/8g4y8a3xmkd2n0bnr7wc1jsg60gp550s-pulseeffects-4.4.7.drv
building '/nix/store/h6j015zk8h8p9xy2z64qki3r1j1zhpna-python2.7-PyQt-x11-gpl-4.12.drv'...
unpacking sources
unpacking source archive /nix/store/hj68y74aa8ldambjn5kahi4ac0ammrp3-PyQt4_gpl_x11-4.12.tar.gz
source root is PyQt4_gpl_x11-4.12
setting SOURCE_DATE_EPOCH to timestamp 1482760115 of file PyQt4_gpl_x11-4.12/doc/html/threads.html
patching sources
configuring
/nix/store/63karsgdg7fm3q0if4zfd7apbd8ac1ci-stdenv-linux/setup: line 1312: lndir: command not found
builder for '/nix/store/h6j015zk8h8p9xy2z64qki3r1j1zhpna-python2.7-PyQt-x11-gpl-4.12.drv' failed with exit code 127
cannot build derivation '/nix/store/bz3wrlp2wprl5bmm2d92x146i5v1sn1v-ffado-2.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rsyxgadvf4il4rc86dd12mgf4sfkyl8q-jack2-1.9.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nccxmq4nvv3fwcbaq0sjy6s81rxkr209-lsp-plugins-1.1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8g4y8a3xmkd2n0bnr7wc1jsg60gp550s-pulseeffects-4.4.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8g4y8a3xmkd2n0bnr7wc1jsg60gp550s-pulseeffects-4.4.7.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56712
