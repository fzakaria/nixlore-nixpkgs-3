From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: 9fed420 -> 233543d
Date: Sat, 30 Apr 2016 21:01:49 +0000
Message-ID: <15122.c215995344@nixpkgs.nixlore.dev>
In-Reply-To: <15122@nixpkgs.nixlore.dev>
References: <15122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15122#issuecomment-215995344
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not related to this PR in particular but: the version really should use the date of the commit, per conventions. Revisions by themselves are not valid versions. Secondly, I wonder if there's a reason why fetchgit is used instead of generated tarballs.
