From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 15 Nov 2017 19:27:15 +0000
Message-ID: <31410.c344701283@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-344701283
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed with @NeQuissimus , the previous commit/test may not have been pretty, but it did reveal bugs in the packaging before that yielded unusable nixos packages. cassandra would run, but if you tried to join it to a cluster, it would segfault due to a missing compression library.

<snip> scratch that about the repair. it did exist.
