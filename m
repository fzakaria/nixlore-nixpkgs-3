From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Wed, 02 Mar 2016 14:51:42 +0000
Message-ID: <12770.c191268810@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770#issuecomment-191268810
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas For plain builds, I would say yes.
But Maven will search its repository for binaries, I am pretty sure I would have to alter pom files to make sources available.

Note that due to my limited time right now, I have not been able to clean things up at all. I wanted to get `commonsIo` with all dependencies going first. That should give me/us all the plugins and libs Maven needs to get going. Once that is done, building other libraries should be much easier.
I did want to refactor some things before kicking off another review. There are some things I don't like right now.
