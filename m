From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/munin: New options (and some bugfixes) for service configuration
Date: Fri, 14 Dec 2018 14:50:19 +0000
Message-ID: <51980.c447347432@nixpkgs.nixlore.dev>
In-Reply-To: <51980@nixpkgs.nixlore.dev>
References: <51980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51980#issuecomment-447347432
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further testing, the extraAutoPlugins option doesn't work reliably due to the way Munin searches for plugins. I'll see about fixing that this evening.
