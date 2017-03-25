From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion of change to lib/maintainers.nix
Date: Sat, 25 Mar 2017 08:50:36 +0000
Message-ID: <24309.c289198788@nixpkgs.nixlore.dev>
In-Reply-To: <24309@nixpkgs.nixlore.dev>
References: <24309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24309#issuecomment-289198788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It *is* common to submit a package without listing any maintainer, and I think one could even get push access without being listed in `lib/maintainers.nix`.

`meta.maintainers` field doesn't mean much in reality &ndash; it's mainly a contact &ndash; for the build farm to notify about changes in build status and for people interested e.g. in doing a larger change in the maintained package.
