From: "AudriusButkevicius" <AudriusButkevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 17:27:10 +0000
Message-ID: <10952.c159003046@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159003046
X-GitHub-Login: AudriusButkevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've moved protocol into the syncthing repo as it was painful to maintain. Regardless, dependencies were always vendored, regardless which version you are looking at, so no dependency on other repos. The only thing that has changed was wether the protocol dependency vendored from external repo (and then lives locally), or if it just lives locally.
