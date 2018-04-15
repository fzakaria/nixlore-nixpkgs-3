From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 09:57:02 +0000
Message-ID: <38787.c381394140@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381394140
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an overlay it would be more effort to maintain, more effort to install and would not have the benefits of binary substitutions. I'd be disappointed if there is no way around it but I can't do anything against it of courrse.

I really don't see the big burden of these packages. If they fail to build, they can be disabled or removed. If thats still a problem, I can inline them into the sage expression and not expose them to the nixpkgs tree.
