From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 17.5.327 -> 18.0.391
Date: Sun, 20 Jun 2021 17:11:55 +0000
Message-ID: <81113.c864584726@nixpkgs.nixlore.dev>
In-Reply-To: <81113@nixpkgs.nixlore.dev>
References: <81113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81113#issuecomment-864584726
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm sorry, I missed that you wanted one of us as maintainer before merging. I've added myself now, and rebased onto latest master. I also added the ability to override the unwrapped package, as I did in #124906. This will make it easier to do a minor version bump in a personal overlay.

I'm currently working on v18.5, and will add that patch to this PR if it has not been merged by the time I figure it out. Otherwise, I will create a new PR.

@arximboldi - that looks great. I can see the mention of it [here](www.sidefx.com/faq/question/where-do-i-download-houdini-from/), so it seems like SideFX are OK with using FTP to get packages.
