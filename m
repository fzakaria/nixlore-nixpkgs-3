From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sun, 05 Jan 2020 22:37:13 +0000
Message-ID: <76723.c570955118@nixpkgs.nixlore.dev>
In-Reply-To: <76723@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#issuecomment-570955118
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that the configuration isn't backwards compatible, should this maybe go into a separate package/module?

traefik 1.7 is still supported upstream until ~~september 2020~~ **2021**, and this kind of change should definetly not be backported to 19.09

having this be the only option on master and 20.03 seems reasonable

Otherwise LGTM!

EDIT: https://containo.us/blog/traefik-2-1-in-the-wild/
