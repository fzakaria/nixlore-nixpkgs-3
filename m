From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apt-offline: offline APT package manager
Date: Wed, 12 Mar 2014 11:52:09 +0000
Message-ID: <1837.c37399937@nixpkgs.nixlore.dev>
In-Reply-To: <1837@nixpkgs.nixlore.dev>
References: <1837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1837#issuecomment-37399937
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"is not supported" in context of Nix means that noone tested it on the platform. I wouldn't claim support for darwin if noone even ran the binary to verify it at least starts. When someone confirms that, they can just update the platforms.

From user experience point of view it's good to be defensive here.
