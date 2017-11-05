From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Sun, 05 Nov 2017 16:37:20 +0000
Message-ID: <29366.c341986348@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-341986348
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-raymond we are now using [lib.disabledModules](https://nixos.org/releases/tmp/release-nixos-unstable-small/nixos-18.03pre114662.a46f206271/unpack/nixos-18.03pre114662.a46f206271/nixpkgs/nixos/doc/manual/development/replace-modules.xml) and aszlig wrote a feature for us so we can hash a nixpkgs module and keep track of that hash so we can see if upstream changes happened.

that said, we don't aim on getting nixcloud.email into nixpkgs anymore. that is also true for a bunch of other extensions we are about to release soon. oh and we don't have to use a nixpkgs fork but instead are using the `imports` mechanism only.
