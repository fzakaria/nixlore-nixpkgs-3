From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: new packages ConnMan v1.20 and connman-ui
Date: Sun, 05 Jan 2014 09:47:51 +0000
Message-ID: <1456.c31600241@nixpkgs.nixlore.dev>
In-Reply-To: <1456@nixpkgs.nixlore.dev>
References: <1456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1456#issuecomment-31600241
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think somebody has to test this behavior, i'm pretty curious. Can you
just enable connman and set:

networking.useDHCP = mkOverride 50 true;

in your configuration.nix and tell the result, any error or not?
On Jan 5, 2014 10:43 AM, "Matej Cotman" notifications@github.com wrote:

> @iElectric https://github.com/iElectric your turn, I think...
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1456#issuecomment-31600184
> .
