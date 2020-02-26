From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cadence doesn't see jack
Date: Wed, 26 Feb 2020 19:42:47 +0000
Message-ID: <55574.c591607649@nixpkgs.nixlore.dev>
In-Reply-To: <55574@nixpkgs.nixlore.dev>
References: <55574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55574#issuecomment-591607649
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did indeed.

And I've seen that kind of thing with several other jack apps. I think you *did* fix the cadence issue, but I believe it's more widespread.

My own experience is with jack1 (vs jack2/jackdbus) and that in Debian. I'm not very knowledgeable about jack2 and I wonder if there's some subtle differences in the way the clients interact with the respective jack versions that accounts for some working and others not.
