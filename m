From: "jmatsushita" <jmatsushita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/doc/manual:_handle_unescaped_`<=E2=80=A6>`_in_nixos_m?= =?utf-8?q?odule_descriptions?=
Date: Sun, 17 Mar 2024 11:31:38 +0000
Message-ID: <61800.c2002420124@nixpkgs.nixlore.dev>
In-Reply-To: <61800@nixpkgs.nixlore.dev>
References: <61800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61800#issuecomment-2002420124
X-GitHub-Login: jmatsushita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @flokli how's it going ;)

I just bumped into this today, because of [this line](https://github.com/NixOS/nixpkgs/blame/master/nixos/modules/services/continuous-integration/hercules-ci-agent/settings.nix#L118) and other folks using `nix-darwin` [seem to experience it too](https://github.com/LnL7/nix-darwin/issues/701) and end up [disabling documentation](https://github.com/LnL7/nix-darwin/issues/701#issuecomment-1599630979) to workaround it.

Maybe reopening this issue would give the problem a bit of visibility?
