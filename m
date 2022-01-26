From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: home parameter breaks nextcloud
Date: Wed, 26 Jan 2022 12:02:32 +0000
Message-ID: <81623.c1022134704@nixpkgs.nixlore.dev>
In-Reply-To: <81623@nixpkgs.nixlore.dev>
References: <81623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81623#issuecomment-1022134704
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, while it's annoying, I think adding assertions for this specific service (while this can happen with any that have hardening) isn't a good solution.
