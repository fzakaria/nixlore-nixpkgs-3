From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Mon, 12 Oct 2026 12:35:41 +0000
Message-ID: <572500.c6124375801@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#issuecomment-6124375801
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012123541.m1oLYm4MTV3uIC68f9tRayYy_ocRn1QtBCaFmP69jYE@z>

@RAVENz46 Yeah I understood that. I did include the patch but disabled it by default, you'd have to override the package to enable the patch. I do think it's a maintenance burden but we can basically not care about it too much since it won't be built by default. I think it's a nice escape hatch to provide as a best effort for people who wish to run with `users.mutableUsers = false`.
