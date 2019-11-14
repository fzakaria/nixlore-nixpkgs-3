From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 1.4 -> 1.5 (backport)
Date: Thu, 14 Nov 2019 20:52:23 +0000
Message-ID: <71961.c554074330@nixpkgs.nixlore.dev>
In-Reply-To: <71961@nixpkgs.nixlore.dev>
References: <71961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71961#issuecomment-554074330
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith you should use `git cherry-pick -x` when backporting, that way you retain the reference of the original commit to master
