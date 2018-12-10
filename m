From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 21:57:47 +0000
Message-ID: <50957.c445989776@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-445989776
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This program has no python tests so can you add?

Does it make sense? If they're added later on, we need to remember to set `doCheck = false`; does leaving it as is create any inconvenience?
