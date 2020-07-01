From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Wed, 01 Jul 2020 18:54:32 +0000
Message-ID: <73236.c652590071@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-652590071
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm the new maintainer. Unfortunately I'm already a bit busy with other stuff atm and haven't read the whole issue yet, but patches would be welcome.

Does `vainfo` from `libva-utils` work correctly on your system? On my setup (KBL CPU) VA-API works fine, so I'm not sure if I could reproduce this (but I also never tested the intel-media-sdk samples - only vainfo, mpv and Chromium).
