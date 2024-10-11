From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maildir option not taken into account in postfix
Date: Fri, 11 Oct 2024 06:34:45 +0000
Message-ID: <27689.c2406647337@nixpkgs.nixlore.dev>
In-Reply-To: <27689@nixpkgs.nixlore.dev>
References: <27689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27689#issuecomment-2406647337
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Err, extraConfig was undeprecated, and my use case was fulfilled already anyway. I guess this should be closed.

Yep, the change was reverted in https://github.com/NixOS/nixpkgs/pull/28883 way back the day.

> No idea who to ping though. Do modules not have maintainers in the same way that packages do?

Normally we ping either
* The maintainers of the associated package, or
* The last few people to make a substantial change to the module,

but I'm not going to do that since this appears to be long-resolved.
