From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Sun, 22 Jul 2018 16:38:46 +0000
Message-ID: <39871.c406880130@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-406880130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that the current solution fails to do is setting `DesktopNames` key in the desktop files, making the display manager unable to set `XDG_CURRENT_DESKTOP` in accordance with the [XDG Desktop Entry spec](https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s06.html).
