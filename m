From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Gnupg
Date: Wed, 17 Sep 2014 14:56:20 +0000
Message-ID: <4120.c55906127@nixpkgs.nixlore.dev>
In-Reply-To: <4120@nixpkgs.nixlore.dev>
References: <4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4120#issuecomment-55906127
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'd have to investigate why gnupg2_1 was added to begin with. It may be necessary to fix `git.nix` instead. I see it's low priority and unused by any expression so it's probably fine to just remove.
