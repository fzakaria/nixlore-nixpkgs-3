From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autorepeat module: init
Date: Fri, 26 Feb 2016 16:04:05 +0000
Message-ID: <13474.c189341914@nixpkgs.nixlore.dev>
In-Reply-To: <13474@nixpkgs.nixlore.dev>
References: <13474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13474#issuecomment-189341914
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, too, think that a distribution should not unnecessarily inhibit configuration options of the software it distributes. This makes the distribution inflexible.

As a resolution, though, I propose to establish a set of default per-user configuration options. These would have the same effect as system-wide configuration options but would accomodate the notion of being something targeted at users and not the whole system.
