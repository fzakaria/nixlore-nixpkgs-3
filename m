From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Sat, 02 Dec 2017 14:07:59 +0000
Message-ID: <32212.c348694397@nixpkgs.nixlore.dev>
In-Reply-To: <32212@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#issuecomment-348694397
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has changed from a quick win to re-thinking the API. Is it something that you are ready to tackle @ryantrinkle?

In the original PR, if you add some checks for example that `assert (builtins.match "([[:digit:]]+|[[:digit:]]+:[[:digit:]]+)" str != null)`, it should be enough to validate the current shape.
