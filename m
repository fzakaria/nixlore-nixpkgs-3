From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignition: init messages, tools, and transport2
Date: Wed, 21 Dec 2016 01:39:00 +0000
Message-ID: <20847.c268410452@nixpkgs.nixlore.dev>
In-Reply-To: <20847@nixpkgs.nixlore.dev>
References: <20847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20847#issuecomment-268410452
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recall exactly what it was, @therealpxc, I think I had ended up with paths like `/nix/store/hash-pkg/usr` in the store. I can't easily verify what paths are installed on Linux, so I can put those patches behind a `stdenv.isDarwin` flag if you're confident the produced paths were already okay on Linux.
