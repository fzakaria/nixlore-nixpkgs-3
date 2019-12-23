From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: fix displaying hicolor icons
Date: Mon, 23 Dec 2019 19:52:33 +0000
Message-ID: <76302.c568566560@nixpkgs.nixlore.dev>
In-Reply-To: <76302@nixpkgs.nixlore.dev>
References: <76302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76302#issuecomment-568566560
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I didn't use wrapGAppsHook because the application isn't a GNOME or GTK app and already has a separate wrapper. Although, this doesn't seem like a very clean solution. Do you think it be better to just use wrapGAppsHook anyway?
