From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam login window "slides" down off the screen on launch
Date: Sat, 11 Jul 2020 11:02:10 +0000
Message-ID: <80996.c657043867@nixpkgs.nixlore.dev>
In-Reply-To: <80996@nixpkgs.nixlore.dev>
References: <80996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80996#issuecomment-657043867
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ValveSoftware/steam-for-linux/issues/807 look like the relevant upstream issue though that would suggest the problem isn't new.
In my instance I actually managed to fix this by fiddling with windows' border width on a whim and with my current value Steam windows remain in place / no longer drift.
