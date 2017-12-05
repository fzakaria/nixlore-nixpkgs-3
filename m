From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Tue, 05 Dec 2017 21:10:33 +0000
Message-ID: <32210.c349442445@nixpkgs.nixlore.dev>
In-Reply-To: <32210@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#issuecomment-349442445
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general it is a valid concern, but in case of LibreOffice removing
cruft is also worht something. It looks like there is now dconf in the
closure, but I am not even sure if something is subtly broken without
it.

(This is LibreOffice, where not having a running DBus session can lead
to the disappearance of the menu bar…)
