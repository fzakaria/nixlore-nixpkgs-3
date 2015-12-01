From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morituri fails because of missing CDDB dependency
Date: Tue, 01 Dec 2015 19:18:52 +0000
Message-ID: <11318.c161067900@nixpkgs.nixlore.dev>
In-Reply-To: <11318@nixpkgs.nixlore.dev>
References: <11318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11318#issuecomment-161067900
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess my music taste is too mainstream since I've never run the problem of a missing MusicBrainz entry :-(

I did manage to find a CD with no entry and it did indeed fail as you described. With the code in the pull request the rip succeeded. So looks good to me! Unfortunately I cannot merge it (I really should ask for committer rights at some point).

@domenkozar, @edolstra: Could any of you merge this PR?
