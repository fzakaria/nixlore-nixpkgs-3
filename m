From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] GNOME: 3.22 -> 3.24
Date: Wed, 09 Aug 2017 07:21:59 +0000
Message-ID: <26879.c321174933@nixpkgs.nixlore.dev>
In-Reply-To: <26879@nixpkgs.nixlore.dev>
References: <26879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26879#issuecomment-321174933
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: stuck-at-X: did you try `Alt-SysRq-R Alt-F2` (`SysRq` is also known as `PrtSc`/`PrintScreen`). Although systemd may disable `Alt-SysRq` kernel handling by default. Magic `SysRq` is a kernel mechanism to call some low-level commands, like reset keyboard to a mode where TTY switch works, force a storage sync, etc. If it is disabled, it can still be enabled via `sysctl` most of the time (NixPkgs kernel definitely comes with support for Magic `SysRq`, I use it — but I am not running precisely NixOS, so may be it is off-by-default after some update).

(I do not use or plan to use Gnome — just noticed a mention of a generic problem)
