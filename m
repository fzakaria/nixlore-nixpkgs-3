From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_xfce.xfce4-verve-plugin:_1.1.0_=E2=86=92_2.0.0?=
Date: Thu, 28 Nov 2019 00:36:20 +0000
Message-ID: <74398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed this failing on Hydra.

https://hydra.nixos.org/build/107286973

Fixes build, exo-1 no longer required.

https://git.xfce.org/panel-plugins/xfce4-verve-plugin/commit/?h=isaacschemm/gtk3&id=ca80d4b0471b5419105bb2ad4fbf0037be765d42

Did not test it, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74398
base-commit: d8a57e3614c228d931fe48e75ded615fc15706e5
