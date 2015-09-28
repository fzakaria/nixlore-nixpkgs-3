From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-deps: sh -> bash
Date: Mon, 28 Sep 2015 22:48:32 +0000
Message-ID: <10123.c143895167@nixpkgs.nixlore.dev>
In-Reply-To: <10123@nixpkgs.nixlore.dev>
References: <10123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10123#issuecomment-143895167
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a moment on this, it worked for my initial test package, but it looks like this messes up the hash sometimes somehow, looking into it (this might have the effect of requiring recalc of all `depsSha256` fields...)

Luckily, there are only 3 in nixpkgs, so this is not insurmountable if it turns out to be an issue.
