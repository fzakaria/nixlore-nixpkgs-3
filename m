From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 2.8.1 -> 2.8.2
Date: Fri, 18 Dec 2026 06:26:21 +0000
Message-ID: <589637.c7832300578@nixpkgs.nixlore.dev>
In-Reply-To: <589637@nixpkgs.nixlore.dev>
References: <589637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589637#issuecomment-7832300578
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve conflicts with https://github.com/nixos/nixpkgs/commit/327bbf5cb4a9b1cfb52330156c54c87dd20d1295.

Upstream diff looks good. I wouldn't be surprised if https://github.com/cisco/libsrtp/pull/845 gets a CVE assigned at some point, so let's backport this to 26.11 preemptively.
