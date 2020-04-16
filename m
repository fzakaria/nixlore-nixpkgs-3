From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch: 0.3.0 -> 0.3.1
Date: Thu, 16 Apr 2020 17:23:24 +0000
Message-ID: <85367.c614786572@nixpkgs.nixlore.dev>
In-Reply-To: <85367@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367#issuecomment-614786572
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such that the date is actually incorporated properly in the manpage rather than having 01/01/1970. Please correct me if it can be done better.

Storing just the timestamp, we don't have to do the `set -a` dance but personally I wouldn't care about the date but that's of course your call. It's been fixed.
