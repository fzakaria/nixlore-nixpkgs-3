From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Upgrading_to_git-MASTER_on_Mac_OS_X_gives_me_"unknown_pre-b?= =?utf-8?q?uild_hook_command_=E2=80=98=E2=80=99"?=
Date: Wed, 30 Dec 2015 08:48:06 +0000
Message-ID: <11632.c167958931@nixpkgs.nixlore.dev>
In-Reply-To: <11632@nixpkgs.nixlore.dev>
References: <11632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11632#issuecomment-167958931
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip, that worked for me, too. I downgraded to stable and then was able to upgrade to unstable again. Using `nix-env` with sandbox support enabled currently works for me.
