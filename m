From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Arduino: binaries installed through Boards Manager fail to run
Date: Tue, 03 Dec 2019 20:16:38 +0000
Message-ID: <73965.c561338559@nixpkgs.nixlore.dev>
In-Reply-To: <73965@nixpkgs.nixlore.dev>
References: <73965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73965#issuecomment-561338559
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that we have an extra commit on master that is not on release-19.09: https://github.com/NixOS/nixpkgs/commit/4c85abae94b0a55ff76387c1f1793370a170dda8#diff-556d00d6117d82c7a9b1845340d48283
@tg-x Could you try arduino-1.8.9 from master?

cc @antono @auntie @robberer @bjornfor @bergey
