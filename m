From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: do not default-install ibus-qt
Date: Sat, 10 Aug 2019 17:46:14 +0000
Message-ID: <66449.c520167608@nixpkgs.nixlore.dev>
In-Reply-To: <66449@nixpkgs.nixlore.dev>
References: <66449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66449#issuecomment-520167608
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note: this does not impact `QT_IM_MODULE = "ibus";` since this env var references a Qt platform input plugin. Qt 5.x on NixOS ships with the ibus plugin, e.g. `/nix/store/hkyzwp8xsa8psk8vbivhqjab0qa1j983-qtbase-5.12.0-bin/lib/qt-5.12/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so`)
