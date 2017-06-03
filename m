From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: allow cursor theme customisation. [WIP]
Date: Sat, 03 Jun 2017 13:58:46 +0000
Message-ID: <25974.c305976771@nixpkgs.nixlore.dev>
In-Reply-To: <25974@nixpkgs.nixlore.dev>
References: <25974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25974#issuecomment-305976771
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about this change myself too, however I never got around to it. So it's very welcome.

Maybe it's also possible by setting the system-wide default cursor? A quick google shows that the location for this is `/usr/share/icons/default/index.theme`, so perhaps for NixOS it's `/run/current-system/sw/share/icons/default/index/theme`.
