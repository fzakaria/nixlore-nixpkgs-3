From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] When packaging rubygems, prune git repos from the bundler cache
Date: Thu, 11 Apr 2019 00:09:22 +0000
Message-ID: <59284.c481916902@nixpkgs.nixlore.dev>
In-Reply-To: <59284@nixpkgs.nixlore.dev>
References: <59284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59284#issuecomment-481916902
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the other thing I can think of—I don't have a hot clue how I'd implement this but I'd guess it's possible?—would be to have the cache be a separate entry in the nix store for repos whose source is a git repo.
