From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 18:51:12 +0000
Message-ID: <61250.c491942172@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491942172
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've discussed with `dalias` on `#musl` freenode IRC and he confirmed that the line being different in this test failure is benign.

He also replied to the mailing list thread, but it isn't in the archive yet so I can't link it yet.

I think we should disable this test for now somehow, so that coreutils builds fine with musl even without sandbox.
