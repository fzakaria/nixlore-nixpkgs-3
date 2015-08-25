From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Apache configuration improvements
Date: Tue, 25 Aug 2015 19:44:41 +0000
Message-ID: <9435.c134715560@nixpkgs.nixlore.dev>
In-Reply-To: <9435@nixpkgs.nixlore.dev>
References: <9435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9435#issuecomment-134715560
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that choosing the MPM module based on the version rebuilds the man pages when changing the package version so I took that out again.

@edolstra the test now works when the user doesn't exist yet, good catch :)
