From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Thu, 14 Feb 2019 12:59:33 +0000
Message-ID: <53672.c463618122@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-463618122
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus you probably can make the PR while it builds; I used the patch within Nixpkgs and used the `switch-to-configuration` test (with #55744 applied) to validate the fix.

Though didn't think of contributing it as a patch as it's a transient issue, but then again I don't know how often the kernel do a release and how quickly they react to such situations.
