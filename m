From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skopeo: 0.2.0 -> 1.0.0, don't set policy and tmpdir during build
Date: Fri, 15 May 2020 14:52:54 +0000
Message-ID: <87821.c629278888@nixpkgs.nixlore.dev>
In-Reply-To: <87821@nixpkgs.nixlore.dev>
References: <87821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87821#issuecomment-629278888
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should just accept that it doesn't work out of the box.

It seems you are right :(

> This issue is about more than just Skopeo, and more than just this one file. See containers/libpod#6053.

I don't think the Graham proposal would fix our current issue.
