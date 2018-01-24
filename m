From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchive: 3.3 -> 3.4
Date: Wed, 24 Jan 2018 00:30:05 +0000
Message-ID: <34211.r91031433@nixpkgs.nixlore.dev>
In-Reply-To: <34211@nixpkgs.nixlore.dev>
References: <34211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34211#pullrequestreview-91031433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin
```
mkdir -p /nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4/share/man/man1
cp -f enchive /nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4/bin
gzip < enchive.1 > /nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4/share/man/man1/enchive.1.gz
'/nix/store/1zmmh2b9vrs85ng51nswpcxiybl4c0h9-source/enchive-mode.el' -> '/nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4/share/emacs/site-lisp/enchive-mode.el'
post-installation fixup
gzipping man pages under /nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4/share/man/
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4/bin
patching script interpreter paths in /nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4
/nix/store/h5yc1x2mbl9a4xcyysmjrm14qmqqc7rj-enchive-3.4
```
