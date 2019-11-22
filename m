From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless nixos module name leads to confusion
Date: Fri, 22 Nov 2019 22:24:05 +0000
Message-ID: <73942.c557716805@nixpkgs.nixlore.dev>
In-Reply-To: <73942@nixpkgs.nixlore.dev>
References: <73942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73942#issuecomment-557716805
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I can speak for the maybe 15 people I've encountered that had no idea what software `networking.wireless` was. If it were a custom nixos interface working with everything wireless in existence, maybe it could be so abstract. But you can clearly identify here it's just wpa_supplicant, and I've also thought it should just be named as such. It's just as identifiable as `network-manager` and the last thing you want is someone to be confused/misconstrued on which network setup they have. Especially if you're switching to NixOS.
