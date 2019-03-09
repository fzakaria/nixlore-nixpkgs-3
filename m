From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Sat, 09 Mar 2019 11:11:27 +0000
Message-ID: <57033.c471167928@nixpkgs.nixlore.dev>
In-Reply-To: <57033@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#issuecomment-471167928
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had much success in making notifications work. Someone has a [minimal example](https://github.com/Mic92/themenabend-nixos/blob/master/nix-shebang-python) that mimicks how it's done in `mkchromecast` but if you add `--pure` to that it emits `gi.repository.GLib.Error: g-exec-error-quark: Failed to execute child process “dbus-launch” (No such file or directory) (8)`. The system tray icon still works, it only won't emit notifications during the Chromecast device scan as far as I can tell.
