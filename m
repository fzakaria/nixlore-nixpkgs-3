From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 50 (release-18.09)
Date: Tue, 30 Oct 2018 22:15:16 +0000
Message-ID: <49464.c434489743@nixpkgs.nixlore.dev>
In-Reply-To: <49464@nixpkgs.nixlore.dev>
References: <49464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49464#issuecomment-434489743
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa I started porting our systemd v239 fork to the latest version. I decided to pick all the stable patches from upstream since there are more fixed issues that we shouldn't just ignore.


https://github.com/NixOS/systemd/pull/24


I am looking for more tests for that changeset and for more reviewers. I am running a few boxes with those changes without major issues.
