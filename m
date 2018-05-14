From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos:_stumpwm:_switch_from_package_marked_as_b?= =?utf-8?q?roken_to_working_quick=E2=80=A6?=
Date: Mon, 14 May 2018 15:20:46 +0000
Message-ID: <40501.c388856177@nixpkgs.nixlore.dev>
In-Reply-To: <40501@nixpkgs.nixlore.dev>
References: <40501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40501#issuecomment-388856177
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> currently not working as it uses a stumpwm package explicitly marked as broken (pkgs.stumpwm).

Thanks for noticing we have another package that works!

Let's get rid of the broken package (it has been broken for a while), there's no reason to keep it in addition to a working one. 
Can you please add a commit to remove the broken `pkgs.stumpwm` so we can clean this up?
