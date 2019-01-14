From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala_0_38, vala_0_40, vala_0_42: add configuration to disable graphviz (to reduce closure size)
Date: Mon, 14 Jan 2019 04:33:55 +0000
Message-ID: <53000.c453900330@nixpkgs.nixlore.dev>
In-Reply-To: <53000@nixpkgs.nixlore.dev>
References: <53000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53000#issuecomment-453900330
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace - Yeah, that's because this branch wasn't rebased on latest `master`/`staging`, which has upgraded Vala to `0.42.4` and `0.40.12`; I tested by changing the versions locally because I'm afraid of rebasing :stuck_out_tongue: Just rebased on `staging` with the new versions and force-pushed.
