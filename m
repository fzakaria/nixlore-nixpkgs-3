From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: fix syntax error during bootstrap
Date: Wed, 24 Feb 2016 09:54:02 +0000
Message-ID: <13395.c188170683@nixpkgs.nixlore.dev>
In-Reply-To: <13395@nixpkgs.nixlore.dev>
References: <13395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13395#issuecomment-188170683
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the syntax `while ... < <(...)>` over `cmd | while` because the latter runs in a subshell. Doesn't matter much here, but in general that's preferrable.

I'll try to fix this in another way.
