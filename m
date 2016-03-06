From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkvtoolnix: GUI is not being built
Date: Sun, 06 Mar 2016 14:01:19 +0000
Message-ID: <13714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13714
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying (unsuccesfully) to build mkvtoolnix-gui. `legacyGUI` option should be on by default but seems to do nothing (there is no GUI binary in the build output) and if I set `withGUI` to true nix gives this error:

```
error: cannot coerce a set to a string, at nixpkgs/pkgs/applications/video/mkvtoolnix/default.nix:20:3
```

Also in the `./configure` log I noticed this:

```
configure: WARNING: unrecognized options: --with-mkvtoolnix-gui, --enable-gui, --enable-wxwidgets
```

So something is definitely not right. Is anybody using this package? @Fuuzetsu?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13714
