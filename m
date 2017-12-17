From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: Separate profiles
Date: Sun, 17 Dec 2017 22:09:56 +0000
Message-ID: <32776.r84012820@nixpkgs.nixlore.dev>
In-Reply-To: <32776@nixpkgs.nixlore.dev>
References: <32776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32776#pullrequestreview-84012820
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note: This pr is ***very*** easy to review if you go commit by commit, way to go @zimbatm!

This looks amazing, and I completely agree with why you've made the change. I'm slightly concerned about the symlinks, see my comment as to why. However -- the alternative is a bit 😬 .

**Updated** one _good_ thing about using stub files in place of the symlinks is we have an opportunity to emit a trace saying it has been moved to XYZNEWPATH, meaning we don't have to maintain those stubs / symlinks forever.

Reviewed-by: grahamc <grahamc@users.noreply.github.com>
