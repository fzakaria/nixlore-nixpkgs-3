From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Thu, 26 Jan 2017 20:18:53 +0000
Message-ID: <22058.c275501623@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275501623
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, it's not a big deal. I thought this would be a nice and useful thing for more people, since I don't think we have a good solution for mix-and-match workloads today. Yes, in principle someone can use `fetchTarball`, but nobody knows about it, and having an endorsed function for this feels like it's first-class support whereas just telling people to `fetchTarball` a URL that GitHub doesn't make very obvious doesn't feel like that. I acknowledge that the whole thing is a pretty thin abstraction. In retrospect I probably should've just pushed and nobody would've noticed 😄
