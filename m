From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdrm doesn't build against musl (regression)
Date: Sun, 22 Sep 2019 23:02:28 +0000
Message-ID: <66441.c533926639@nixpkgs.nixlore.dev>
In-Reply-To: <66441@nixpkgs.nixlore.dev>
References: <66441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66441#issuecomment-533926639
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 I'm still seeing this. Does [b577340](https://github.com/NixOS/nixpkgs/commit/b577340eb5bc3b72549f0544b50e2e37df78bf12) fix the issue? If so, we can apply it to master.

Yes, it fixes it, and we should in your #69270.
