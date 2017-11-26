From: "vklquevs" <vklquevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] i686 support
Date: Sun, 26 Nov 2017 13:07:26 +0000
Message-ID: <31089.c347007548@nixpkgs.nixlore.dev>
In-Reply-To: <31089@nixpkgs.nixlore.dev>
References: <31089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31089#issuecomment-347007548
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered a common package that will not build on i686 (#32074).
I think supporting any arch other than the two most commonly used (64-bit linux and darwin) would help root out other reliance on externally-built binaries.
