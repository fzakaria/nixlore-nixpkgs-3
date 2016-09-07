From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove travis builds.
Date: Wed, 07 Sep 2016 04:11:51 +0000
Message-ID: <18376.c245169872@nixpkgs.nixlore.dev>
In-Reply-To: <18376@nixpkgs.nixlore.dev>
References: <18376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18376#issuecomment-245169872
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin It saves time. If Travis builds correctly, nobody has to manually check that a given PR builds. If Travis gave half false negatives, it would still prevent humans from building half of the time. 

That said, y'all work on this much more than I do and if Travis doesn't save you time, then please disregard my comments.
