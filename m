From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode on kernel 5.x garbles the screen after short time working
Date: Tue, 18 Feb 2020 14:15:00 +0000
Message-ID: <80439.c587480079@nixpkgs.nixlore.dev>
In-Reply-To: <80439@nixpkgs.nixlore.dev>
References: <80439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80439#issuecomment-587480079
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never seen something like this. I have two machines running 5.5.2 and 5.3.11 but I had no issue with rxvt-unicode. Can you try `pkgs.linuxPackages_latest`? It should be at 5.5.
