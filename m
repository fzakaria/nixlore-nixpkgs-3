From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 with Wayland backend ignores options in settings.ini
Date: Mon, 20 Nov 2017 15:45:05 +0000
Message-ID: <31293.c345735159@nixpkgs.nixlore.dev>
In-Reply-To: <31293@nixpkgs.nixlore.dev>
References: <31293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31293#issuecomment-345735159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then they are most likely broken outside of GNOME (usually missing icon theme) anyway and should be changed to `wrapGAppsHook`.
