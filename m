From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Tue, 11 Dec 2018 00:04:36 +0000
Message-ID: <50957.c446022221@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-446022221
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I respectfully disagree. I don't see the benefit of disabling the tests when there are none, as it brings virtually no benefits while exposing the package (and nixpkgs) to unnecessary risk.

But if you feel strongly about it, I'll add it. I am just not convinced it's a good idea.
