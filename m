From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 20:28:27 +0000
Message-ID: <87702.c628228153@nixpkgs.nixlore.dev>
In-Reply-To: <87702@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#issuecomment-628228153
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this on the [logrotate man page](https://linux.die.net/man/8/logrotate) so I'll change it to a list of submodules:
> Later config files may override the options given in earlier files, so the order in which the logrotate config files are listed is important.
