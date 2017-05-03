From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python/wrapper.nix: Don't try to wrap pyc files
Date: Wed, 03 May 2017 18:30:42 +0000
Message-ID: <25184.c298996593@nixpkgs.nixlore.dev>
In-Reply-To: <25184@nixpkgs.nixlore.dev>
References: <25184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25184#issuecomment-298996593
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, `libexec`makes sense. But are there any examples of packages that have sub-directories in `bin`?
