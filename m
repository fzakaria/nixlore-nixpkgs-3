From: "dlight" <dlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow boot in subdirectory of a partition (working, asking for agreement)
Date: Wed, 06 Jul 2022 16:01:02 +0000
Message-ID: <3111.c1176403090@nixpkgs.nixlore.dev>
In-Reply-To: <3111@nixpkgs.nixlore.dev>
References: <3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3111#issuecomment-1176403090
X-GitHub-Login: dlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it was attempted in a PR in #3143 by @lethalman, closed due "This code is wrong, makes wrong assumptions about the order of mounts." and then made into an issue in #4972

So I'm unsure if this approach even work

But I would like to have a boot.rootSubdir option.. @Profpatsch can I make a PR?
