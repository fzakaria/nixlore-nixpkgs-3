From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update packages
Date: Mon, 29 Apr 2019 21:04:10 +0000
Message-ID: <58131.c487743116@nixpkgs.nixlore.dev>
In-Reply-To: <58131@nixpkgs.nixlore.dev>
References: <58131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58131#issuecomment-487743116
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit I'm happy to integrate this, as long as the default `tools` package version remains a `25.x`. Can you change the pull request so that this version becomes the default again?

Once we have decent gradle build support then the 26.1.x version can be made the default.

Making 26.1.x the default now will break the `androidenv.buildApp {}` function in the default installation, which IMO isn't very nice.
