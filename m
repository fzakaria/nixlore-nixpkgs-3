From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xfce: delay package selection for pulseaudio volume to nixos modules
Date: Mon, 18 Dec 2017 16:37:46 +0000
Message-ID: <23382.c352481579@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382#issuecomment-352481579
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, having a Nixpkgs option that selects `volumed` implementation is a bad idea at all. `xfce4-volumed` and `xfce4-volumed-pulse` are two separate programs, that don't share Git history or seemingly any of the code. Currently there is no way to install both.
