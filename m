From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HTTPS urls
Date: Mon, 22 Apr 2019 16:36:23 +0000
Message-ID: <60010.c485469335@nixpkgs.nixlore.dev>
In-Reply-To: <60010@nixpkgs.nixlore.dev>
References: <60010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60010#issuecomment-485469335
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If found pretty much all of those because repology said they automatically redirect to HTTPS when you try to access HTTP: https://repology.org/repository/nix_unstable/problems

And almost all of them are the `homepage` attribute. That's probably why they weren't included in previous refactors.
