From: "stgraber" <stgraber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Mon, 07 Aug 2017 06:14:30 +0000
Message-ID: <27967.c320577703@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320577703
X-GitHub-Login: stgraber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors you posted above suggest that your running LXD daemon is 2.0.x or similar but the binaries you're using to talk to it are from LXD 2.9 or higher. This is why "lxc network" as well as the newer "lxd init" both fail telling you that you're talking to a LXD which doesn't understand what they're trying to do.
