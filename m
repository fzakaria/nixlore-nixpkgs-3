From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Wed, 07 Nov 2018 19:20:47 +0000
Message-ID: <48637.rc231642752@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r231642752
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/elementary-default-settings/launchers/io.elementary.calendar.dockitem b/pkgs/desktops/elementary/desktop/elementary-default-settings/launchers/io.elementary.calendar.dockitem
> @@ -0,0 +1,4 @@
> +[PlankDockItemPreferences]
> +Launcher=file:///run/current-system/sw/share/applications/io.elementary.calendar.desktop
> +
> +

this has 2 newlines, other have none
