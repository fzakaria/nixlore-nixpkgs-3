From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/wrapper.nix: Don't try to wrap pyc files
Date: Sun, 30 Apr 2017 07:56:59 +0000
Message-ID: <25184.c298217806@nixpkgs.nixlore.dev>
In-Reply-To: <25184@nixpkgs.nixlore.dev>
References: <25184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25184#issuecomment-298217806
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would we want it to look into subdirectories of $srcstore/bin? There shouldn't even be any subdirectories.
