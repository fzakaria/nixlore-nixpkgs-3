From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CODEOWNERS file for review requests
Date: Wed, 19 Jul 2017 12:51:00 +0000
Message-ID: <27499.c316375664@nixpkgs.nixlore.dev>
In-Reply-To: <27499@nixpkgs.nixlore.dev>
References: <27499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27499#issuecomment-316375664
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could divide the file into two parts:

1. The top part which is periodically populated from `meta.maintainers`. This should be done on each branch.
2. The lower part which is manually populated and takes precedence because order matters. There wouldn't be many of these entries and they would change also only rarely.

Cherry-picking shouldn't be an issue then I think.

Otherwise, we indeed keep it as @edolstra suggested and later on try to implement some kind of bot that handles `meta.maintainers`.
