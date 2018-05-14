From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos:_stumpwm:_switch_from_package_marked_as_b?= =?utf-8?q?roken_to_working_quick=E2=80=A6?=
Date: Mon, 14 May 2018 16:26:50 +0000
Message-ID: <40501.c388878622@nixpkgs.nixlore.dev>
In-Reply-To: <40501@nixpkgs.nixlore.dev>
References: <40501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40501#issuecomment-388878622
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @xeji. Could we simply go ahead with this commit without deleting the other broken package?

I'm a bit uncomfortable deleting `pkgs.stumpwm`, as there might be a reason to have a non-quicklisp builds we don't understand yet. I haven't explored the non-quicklisp builds NixPkgs has. Furthermore, `pkgs.stumpwm` is marked as broken, so it's not causing much trouble.

I can open another request to cleanup broken NixPkgs more systematically later on, once I understand the compromises involved.
