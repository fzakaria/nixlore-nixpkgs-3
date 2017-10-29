From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:32:02 +0000
Message-ID: <30922.c340255273@nixpkgs.nixlore.dev>
In-Reply-To: <30922@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#issuecomment-340255273
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh Thanks for your review. I addressed all the problems mentioned.
`bpython-gtk` was removed since `0.14`, and `urwid` is already in nixpkgs, so I added it as `propagatedBuildInput`.
