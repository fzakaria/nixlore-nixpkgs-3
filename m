From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.20.0 -> 1.20.5
Date: Mon, 18 May 2020 12:13:01 +0000
Message-ID: <87755.c630140966@nixpkgs.nixlore.dev>
In-Reply-To: <87755@nixpkgs.nixlore.dev>
References: <87755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87755#issuecomment-630140966
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: this problem has now been fixed upstream: https://git.dpkg.org/cgit/dpkg/dpkg.git/commit/?id=2261027

My understanding is that now there are two alternatives:

1. point to upstream sources instead of the release
2. keep the existing patch and remove it once the next upstream release is published

I'm assuming 2.) above, and made a `# NOTE` comment in the derivation.

Please let me know if that's the preferred approach.
