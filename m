From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: Update to 5.1.2
Date: Fri, 16 May 2014 04:23:16 +0000
Message-ID: <2653.c43295555@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653#issuecomment-43295555
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I have an old NixOS 13.10 Vagrant box, and I have Nix installed on my Mac, so I tested with both.

I'm not entirely sure how to use Hydra effectively (yet); the following are still questions I'd love to have answered:
- How exactly does Hydra know to initiate a build? Are other maintainers requesting the build explicitly, or is it listening in on GH PRs?
- How can I track down builds that are related to my (or other's) PRs?
