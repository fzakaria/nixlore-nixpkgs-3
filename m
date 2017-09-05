From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Overhaul quicklisp-to-nix
Date: Tue, 05 Sep 2017 15:01:03 +0000
Message-ID: <28810.c327203460@nixpkgs.nixlore.dev>
In-Reply-To: <28810@nixpkgs.nixlore.dev>
References: <28810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28810#issuecomment-327203460
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not know about that quoting behavior. Thanks!

I don’t know why I didn’t think to use basename. Brain fart. Sorry about that.

Correct. Skipping Rhee build is now the default. I suppose I should have removed the unnecessary overrides.
