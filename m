From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 does not start with SDDM
Date: Fri, 15 Dec 2017 21:49:37 +0000
Message-ID: <24298.c352120483@nixpkgs.nixlore.dev>
In-Reply-To: <24298@nixpkgs.nixlore.dev>
References: <24298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24298#issuecomment-352120483
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar

> Not sure if that's not expected behaviour, it may be that GNOME 3 really requires GDM nowadays. Maybe see if that works on Fedora/Arch?

GNOME Shell should still be independent of the display manager. It works at least with SLiM and LightDM.
