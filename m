From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding railcar container module
Date: Fri, 30 Aug 2019 13:59:21 +0000
Message-ID: <56411.c526612338@nixpkgs.nixlore.dev>
In-Reply-To: <56411@nixpkgs.nixlore.dev>
References: <56411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56411#issuecomment-526612338
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, it's been a while but I finally made some progress on this :sparkles: 

Mounts into an OCI container now use a similar declarative structure as `filesystems`, making it all a bit less boilerplate-y. I adjusted the `railcar` module and docs accordingly.

I kinda wanted to add a test for all this, but couldn't figure out how to make that work. I'd love to add one later, but also kinda just wanna see this merged :grimacing: So I'll do another PR at some point with tests (famous last words, I know)
