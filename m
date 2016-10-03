From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] dunst service: init [wip, stalled]
Date: Mon, 03 Oct 2016 05:36:46 +0000
Message-ID: <19183.c251030124@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183#issuecomment-251030124
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like while the notification server is running, it isn't respecting our configuration. When I run the service manually using the command in the unit file, it does respect the configuration. Any ideas @matthiasbeyer? BTW, I'm happy to grant you commit access to my fork if you'd like to work collaboratively on polishing this up.
