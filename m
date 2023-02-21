From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam icon is broken and huge with gnome-shell
Date: Tue, 21 Feb 2023 07:33:31 +0000
Message-ID: <87774.c1437979380@nixpkgs.nixlore.dev>
In-Reply-To: <87774@nixpkgs.nixlore.dev>
References: <87774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87774#issuecomment-1437979380
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/issues/124965#issuecomment-904020549
That workaround fixes the icon in the systray, but breaks the icons in `rofi`.
I'm guessing the root issue is with launchers that use `gdk-pixbuf`.
