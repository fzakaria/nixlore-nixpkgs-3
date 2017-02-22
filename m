From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sway: module
Date: Wed, 22 Feb 2017 00:10:29 +0000
Message-ID: <23059.c281524733@nixpkgs.nixlore.dev>
In-Reply-To: <23059@nixpkgs.nixlore.dev>
References: <23059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23059#issuecomment-281524733
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Done, though I think the setcap has to be done during sway install and not through module?
@offlinehacker yea it is wayland, I DON'T think it uses x11. I know it uses weston and wayland IIRC
