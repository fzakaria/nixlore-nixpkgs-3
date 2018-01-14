From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sun, 14 Jan 2018 19:50:28 +0000
Message-ID: <33675.c357537058@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357537058
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think calling home-assistant using `--skip-pip` from its module in combination with a module configuration to specify extra Packages is a good idea.

If the list of packages grows too much, we might do some plugins to packages translation in there, but as a start, this might be enough.

Good to already see some of those packages landing in nixpkgs :-)

It would maybe make sense to put `home-assistant-frontend` behind a `frontendSupport` argument of the package itself (defaulting to true), as it's pretty much the first thing home-assistant wants to start ;-)
