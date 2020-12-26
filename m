From: "SandwichChef" <SandwichChef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Sat, 26 Dec 2020 10:02:30 +0000
Message-ID: <57290.c751340618@nixpkgs.nixlore.dev>
In-Reply-To: <57290@nixpkgs.nixlore.dev>
References: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-751340618
X-GitHub-Login: SandwichChef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remarkably, I can't even find one. ```find / -name "X.log"``` returns nothing, and /var/log is empty except for journals.

Anyways, it appears that it has something to do video memory.

https://files.catbox.moe/mtsn2n.jpg
