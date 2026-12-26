From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gunicorn: 26.2.2 -> 27.0.1
Date: Sat, 26 Dec 2026 11:39:18 +0000
Message-ID: <578075.c8092044319@nixpkgs.nixlore.dev>
In-Reply-To: <578075@nixpkgs.nixlore.dev>
References: <578075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578075#issuecomment-8092044319
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226113918.Yqo6zw2fJXOeSCyza9UhVpjBOe_WivAlKaEYrIPVPEg@z>

Rebased, @dotlambda, thanks for the heads-up. I forgot about this PR.

We've been running this version in production for quite some time now, in a mixed http/1.1 & http/2 environment. I think it might be worth packaging `gunicorn-h1c` but as stated below, I'd leave that as a follow-up.
