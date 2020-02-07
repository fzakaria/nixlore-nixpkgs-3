From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Fri, 07 Feb 2020 14:01:16 +0000
Message-ID: <79258.c583401018@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-583401018
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another problem is that anbox can't connect to network.

This used to work.  Note that the routing is not visible with `ip route`, you need to run `ip route show table 0`: https://github.com/NixOS/nixpkgs/pull/57826#issuecomment-474339514
