From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] trunk-combined fails to evaluate
Date: Fri, 11 Jan 2019 18:43:24 +0000
Message-ID: <53751.c453616537@nixpkgs.nixlore.dev>
In-Reply-To: <53751@nixpkgs.nixlore.dev>
References: <53751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53751#issuecomment-453616537
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this should be fixed by https://github.com/NixOS/nixpkgs/pull/53806 (at least my local Hydra managed to evaluate `release-combined` with that change applied).
