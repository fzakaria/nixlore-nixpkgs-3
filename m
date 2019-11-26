From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slic3r: patch to fix compile error if Boost > 1.55
Date: Tue, 26 Nov 2019 07:59:02 +0000
Message-ID: <74251.c558508046@nixpkgs.nixlore.dev>
In-Reply-To: <74251@nixpkgs.nixlore.dev>
References: <74251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74251#issuecomment-558508046
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with my patch commented out (ie. testing the master code), the ofborg bot passed all checks.

So I got a #nixos IRC channel user to test slic3r from master and they were able to reproduce the error, so I guess I'm not using the bot correctly.

Gotta run right now, but I'll force push the correct PR in a few hours.
