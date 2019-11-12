From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Tue, 12 Nov 2019 20:26:06 +0000
Message-ID: <71390.c553099150@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-553099150
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm thinking it might make more sense in nixos to not launch through the wrapper default, but to add the option `services.gnome3.core-shell.realtimeScheduling` to enable this. Thoughts?

Actually, after thinking about it I don't think there's much point without https://github.com/NixOS/nixpkgs/issues/54150, as we can only influence default values. Which isn't much use, it doesn't enable it. I would only enables **support**. So it's more of an implementation detail, and it's pretty harmless capability anyways.
