From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webkitgtk222x: init at 2.22.2
Date: Sat, 06 Oct 2018 10:47:25 +0000
Message-ID: <47949.c427564266@nixpkgs.nixlore.dev>
In-Reply-To: <47949@nixpkgs.nixlore.dev>
References: <47949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47949#issuecomment-427564266
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrashk I'd say it's fine if we add `webkitgtk222x` and point astroid 0.14 to it in a second commit.
It's then not introduced without any consumer.
#45950 can then make 2.22.x a default and remove 2.20.5, as it currently also bumps and defaults 2.20.x to 2.22.x.
