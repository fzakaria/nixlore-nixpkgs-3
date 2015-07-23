From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript test fails
Date: Thu, 23 Jul 2015 23:37:21 +0000
Message-ID: <8965.c124269224@nixpkgs.nixlore.dev>
In-Reply-To: <8965@nixpkgs.nixlore.dev>
References: <8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8965#issuecomment-124269224
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test fails because required files are missing from the release tarball! The release available from Hackage is incomplete. This is a bug that should be fixed upstream.
