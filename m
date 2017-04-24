From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add skypeforlinux beta (new)
Date: Mon, 24 Apr 2017 10:05:21 +0000
Message-ID: <25155.c296603524@nixpkgs.nixlore.dev>
In-Reply-To: <25155@nixpkgs.nixlore.dev>
References: <25155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25155#issuecomment-296603524
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about calling the attribute `skypeUnstable` instead? It is going to be the next version, replacing the current `skype`. The name could be `skype-unstable-${version}`. The expression could also live in the `skype/` folder.
