From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.papis: fix build by disabling over-specific yaml output tests
Date: Thu, 02 May 2019 13:12:21 +0000
Message-ID: <60674.c488667134@nixpkgs.nixlore.dev>
In-Reply-To: <60674@nixpkgs.nixlore.dev>
References: <60674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60674#issuecomment-488667134
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A release to papis should be pretty close, there is only one PR left. Once we merge this, we will need to revert it afterwards. meanwhile people can disable the checkPhase in overlays. Not sure what to do.
