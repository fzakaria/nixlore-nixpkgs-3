From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tahoe-lafs: 1.12.1 -> 1.13.0
Date: Tue, 19 Feb 2019 16:40:00 +0000
Message-ID: <53873.c465210683@nixpkgs.nixlore.dev>
In-Reply-To: <53873@nixpkgs.nixlore.dev>
References: <53873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53873#issuecomment-465210683
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's merge it.

I have, after chatting with upstream, learned that the breakage of `tahoe start` and friends is semi-intentional and won't be fixed. I am otherwise able to get the client to locally work with the newer `tahoe run` subcommand. If there's further breakage, I haven't found it.
