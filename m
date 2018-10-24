From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots.examples: prefix example binaries
Date: Wed, 24 Oct 2018 22:00:33 +0000
Message-ID: <49078.c432843235@nixpkgs.nixlore.dev>
In-Reply-To: <49078@nixpkgs.nixlore.dev>
References: <49078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49078#issuecomment-432843235
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'll think about it tomorrow. The examples output isn't really meant to be added to systemPackages / end up in a user's PATH so I didn't worry about that but if someone would add it that would indeed cause problems (but they could also be avoided with meta.priority).

But basically wlroots.examples is only intended for testing purposes and not to be actually "installed" (there probably shouldn't even be an output for it, but I thought it might be useful for testing purposes and in case we'll write NixOS tests at some point).
