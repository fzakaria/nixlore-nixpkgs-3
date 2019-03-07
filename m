From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 07 Mar 2019 16:44:54 +0000
Message-ID: <57027.c470601674@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-470601674
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding libsoup, it was previously propagated by libchamplain but meson port moved it to Requires.private` so I stopped propagating it https://github.com/NixOS/nixpkgs/commit/6b8c1d9f4e792914fcad718d7e9b661c636de921 I added it to eds to fix elementary calendar https://github.com/NixOS/nixpkgs/commit/025960d2296456b8a4cc3b2bcd5a6c624c68a54b
