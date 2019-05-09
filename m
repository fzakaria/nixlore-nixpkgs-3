From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Thu, 09 May 2019 11:43:07 +0000
Message-ID: <59990.c490869248@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#issuecomment-490869248
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with maintaining such a list of patches is that you have to resolve any conflicts manually, e.g. if you try to update the base Nixpkgs version. Whereas with `git rebase`, you get a more-or-less friendly way to resolve conflicts.
