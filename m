From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System Shock 2 on Steam doesn't run
Date: Sun, 24 Sep 2017 17:33:24 +0000
Message-ID: <29709.c331725754@nixpkgs.nixlore.dev>
In-Reply-To: <29709@nixpkgs.nixlore.dev>
References: <29709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29709#issuecomment-331725754
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe the game has its own `libxcb` or something. I don't own the game so I sadly can't check but as @vcunat said other games most likely use `libxcb` too and they work. There is `libxcb` in Steam Runtime -- I'll check dependency graph of random games and see how it looks, now that I finally passed most deadlines and have time for NixOS :D
