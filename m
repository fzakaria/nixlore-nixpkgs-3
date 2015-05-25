From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Mon, 25 May 2015 16:01:21 +0000
Message-ID: <7220.c105256921@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-105256921
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a preliminary branch with some work I did a few weeks ago - `nixos/hardened` - but it still needs work, but it's a start, and mostly touches the NixOS-specific stuff before touching stdenv etc.

There are some obviously wrong commits in here, looking back on it, so I'll review them.

If anyone wants, they're free to make PRs to this branch - just tag the pr with `security` and mark me as the owner to merge it.
