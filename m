From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdc: init at 9.3.0
Date: Fri, 10 Apr 2020 17:23:39 +0000
Message-ID: <69144.c612131552@nixpkgs.nixlore.dev>
In-Reply-To: <69144@nixpkgs.nixlore.dev>
References: <69144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69144#issuecomment-612131552
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see there's merge conflicts again because this PR keeps lingering; I can probably look into it and rebase it again some time this weekend, but I would need some assistance to solve the failed evals (I think they were on platforms that are not available to me) and to get rid of the ugliness. I'm pretty much at the limit of my nix skills with this.

Edit: The failing checks I see now are different from the ones I remember. In this case I also have no idea what they mean, sad to say. Locally getting into a nix-shell works and I can still compile some randomly chosen example snippets from the D homepage.
