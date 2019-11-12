From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable soft real time for gnome shell
Date: Tue, 12 Nov 2019 18:44:20 +0000
Message-ID: <71390.c553048686@nixpkgs.nixlore.dev>
In-Reply-To: <71390@nixpkgs.nixlore.dev>
References: <71390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71390#issuecomment-553048686
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking it might make more sense in nixos to not launch through the wrapper default, but to add the option `services.gnome3.core-shell.realtimeScheduling` to enable this. Thoughts?
