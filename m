From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse not configurable on plasma 5.13
Date: Mon, 02 Jul 2018 07:34:56 +0000
Message-ID: <42548.c401697606@nixpkgs.nixlore.dev>
In-Reply-To: <42548@nixpkgs.nixlore.dev>
References: <42548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42548#issuecomment-401697606
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it works on one machine but still not on the other. They have almost identical configurations. This is the error:

```
peter@mildred:~ $ kcmshell5 mouse
org.kde.kcoreaddons: Error loading plugin "kcm_input" "The shared library was not found."
Plugin search paths are ("/home/peter/.cache/npm-packages/lib/qt-5.11/plugins", "/home/peter/.local/lib/qt-5.11/plugins", "/home/peter/.cache/npm-packages/lib/qt-5.11/plugins", "/home/peter/.local/lib/qt-5.11/plugins", "/home/peter/lib/qt-5.11/plugins", "/run/wrappers/lib/qt-5.11/plugins", "/home/peter/.local/share/flatpak/exports/lib/qt-5.11/plugins", "/var/lib/flatpak/exports/lib/qt-5.11/plugins", "/home/peter/.nix-profile/lib/qt-5.11/plugins", "/nix/var/nix/profiles/default/lib/qt-5.11/plugins", "/run/current-system/sw/lib/qt-5.11/plugins", "/etc/profiles/per-user/peter/lib/qt-5.11/plugins", "/nix/store/ara5mkscd313n3nhxn5602lp68qghcaf-kde-cli-tools-5.13.0/bin")
The environment variable QT_PLUGIN_PATH might be not correctly set
Error loading KCM plugin "kcm_input" "The shared library was not found."
```
