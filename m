From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtiff: 4.0.10 -> 4.1.0
Date: Wed, 06 Nov 2019 16:09:51 +0000
Message-ID: <72092.c550380528@nixpkgs.nixlore.dev>
In-Reply-To: <72092@nixpkgs.nixlore.dev>
References: <72092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72092#issuecomment-550380528
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Allow edits from maintainers" is enabled, like always by default. Did you try pushing something to my branch and it didn't work?
Sorry not coming back to this PR.

Yes, 4.1.0 includes all patches. Should we backport the new version?
Skimming through the [changelog](https://gitlab.com/libtiff/libtiff/blob/master/ChangeLog) I don't see any immediately obvious incompatibilities but I'm not sure about some changes.
So I'd suggest to backport just the patching commit.
