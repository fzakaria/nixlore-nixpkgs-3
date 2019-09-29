From: "mkf" <mkf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwm: 5.6 -> 6.3, and myself as maintainer
Date: Sun, 29 Sep 2019 15:09:30 +0000
Message-ID: <70018.c536311205@nixpkgs.nixlore.dev>
In-Reply-To: <70018@nixpkgs.nixlore.dev>
References: <70018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70018#issuecomment-536311205
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F you said "latest version from repology", while taking a glance of two top AUR entries there, `cwm` and `cwm-git`, looking at their PKGBUILDs, first takes `v6.3` tag and the `cwm-git` takes `linux` branch , that is `v6.3-80-g4154b9b` as of now, so that leaves the consideration still up

afaik that project is about porting a version of cwm deemed stable for openbsd, so retaining the version numbering from there, and then making subsequent fixes, porting that version to linux. so i suppose that maybe what is in that `linux` branch is actually already deemed stable and not just a development branch

although yeah maybe it would be better to first merge the older tagged revision, then investigate how stable can `linux` branch be considered, and maybe then consider putting up a newer ref in another MR.

------

also, when i use that snippet i won't be testing against `master` but against my 19.03, while proposing a merge into master so not really testing the merge that i propose a commit of

(thanks for that snippet tho)
