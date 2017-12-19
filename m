From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Tue, 19 Dec 2017 19:25:39 +0000
Message-ID: <23382.c352861086@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382#issuecomment-352861086
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebuilt system with this patch and both mixer and xfce4-volumed-pulse still work. Thank you a lot! It's much better than relying on (not properly documented) Nixpkgs option.
