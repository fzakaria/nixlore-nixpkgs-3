From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: use closureInfo to load hashes and closure sizes into the Nix DB
Date: Tue, 30 Oct 2018 07:02:13 +0000
Message-ID: <46592.c434192746@nixpkgs.nixlore.dev>
In-Reply-To: <46592@nixpkgs.nixlore.dev>
References: <46592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46592#issuecomment-434192746
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo That is what I was thinking. I do not have any statistics on other users of this function, but I do not see any builds being re-triggered by this change according to the CI here. I would guess that there are no builds to be broken at all. :P
