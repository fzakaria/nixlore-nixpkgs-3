From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bees: Try all findmnt modes in service wrapper
Date: Sun, 25 Aug 2019 04:03:59 +0000
Message-ID: <67411.c524598659@nixpkgs.nixlore.dev>
In-Reply-To: <67411@nixpkgs.nixlore.dev>
References: <67411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67411#issuecomment-524598659
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe the packageOverrides worked, the store hash for bees-service-0.6.1 shown by systemctl remains the same with or without that entry.

And the behaviour of `sudo nix run nixpkgs.bees ... LABEL=bulk` has not changed.
