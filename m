From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: enable building without python2 support
Date: Tue, 14 Apr 2020 13:41:31 +0000
Message-ID: <84515.c613449788@nixpkgs.nixlore.dev>
In-Reply-To: <84515@nixpkgs.nixlore.dev>
References: <84515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84515#issuecomment-613449788
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar We need to check if anything in nixpkgs that (possibly?) depends on ecryptfs doesn't need this feature.

It is hardly usable to any python package unless `toPythonModule` is used.
