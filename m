From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 25 Nov 2019 02:06:19 +0000
Message-ID: <73223.c557958946@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-557958946
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebased on latest master to fix the conflicts.
> 
> However, looking at the test updates, this looks we also switch to socket activation by default.
> 
> Depending on the environment, some people still might want to autostart the phpfpm pools during boot. Can we add a release note entry, explaining how to get them to autostart (is it just `systemd.targets.phpfmp.wantedBy = "multi-user.target"`?)

Definitely. Thank you for bringing that point up, it had slipped by me. Consider me on it.
