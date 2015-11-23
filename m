From: "AudriusButkevicius" <AudriusButkevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 18:18:34 +0000
Message-ID: <10952.c159017459@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-159017459
X-GitHub-Login: AudriusButkevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that it builds, runs and passes the tests doesn't mean its tested. There are many platform specific hacks all over the place, potentially ones which were removed in later versions of the package we are depending on, so I'd still like to know why. By the end of the day, users of your package end up on our forums/issue tracker looking for support when it breaks, so using unsupported deps just increases the support workload we have, and increases the complexity of actually building it.
