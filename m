From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP]: lightdm-web-greeter (3.0.0rc2)
Date: Tue, 14 Aug 2018 17:38:48 +0000
Message-ID: <43536.c412955310@nixpkgs.nixlore.dev>
In-Reply-To: <43536@nixpkgs.nixlore.dev>
References: <43536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43536#issuecomment-412955310
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried running it with `debug_mode: True` and while `lightdm.can_restart` and `lightdm.can_shutdown` were both true, running `lightdm.restart()` and `lightdm.shutdown()` only reloaded the greeter. Also might be good to include https://github.com/Antergos/web-greeter/commit/255a84573f28a079047ceb3cd29f486f87e8cdc3 for HiDPI and setting `services.xserver.displayManager.lightdm.greeters.gtk.enable = false;`.
