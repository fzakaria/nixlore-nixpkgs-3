From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #54980 from danbst/etc-relative"
Date: Thu, 28 Feb 2019 07:21:57 +0000
Message-ID: <56507.c468165704@nixpkgs.nixlore.dev>
In-Reply-To: <56507@nixpkgs.nixlore.dev>
References: <56507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56507#issuecomment-468165704
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what is going on. I would expect you to just directly push a revert directly, given that you didn't even wait for ofBorg checks — and then you could as well push the rever to both branches.

Whatever, reverted in `release-19.03` just by `git revert` — I hope that's the intended action.
