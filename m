From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add tor-browser
Date: Sun, 12 Jan 2014 23:28:33 +0000
Message-ID: <1503.c32138037@nixpkgs.nixlore.dev>
In-Reply-To: <1503@nixpkgs.nixlore.dev>
References: <1503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1503#issuecomment-32138037
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to build tor browser with nix, but their build documentation is quite bad. They use gitian for building packages in a secure deterministic fashion inside a VM. With nix we could do this much better, we just need a brave one to prove this.
