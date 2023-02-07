From: "simensen" <simensen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Tue, 07 Feb 2023 15:42:42 +0000
Message-ID: <81219.c1420987575@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-1420987575
X-GitHub-Login: simensen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xenoscopic Thanks for the information. :) I spent some time yesterday trying to get my local system running on Mutagen 0.16.4. I got it working in terms of correctly locating the agents, but I noted in the PR that it isn't working for docker containers because Mutagen running as root does not seem to be able to find Docker installed via nix.

I'm happy to move any additional discussion to #215142.
