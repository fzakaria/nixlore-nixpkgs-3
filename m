From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Sat, 01 Dec 2018 20:19:09 +0000
Message-ID: <50452.c443455411@nixpkgs.nixlore.dev>
In-Reply-To: <50452@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-443455411
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this patch should work nicely and honestly I'm willing to go ahead with this, without a test, since it's been waiting for a little bit.

I think `RUSTDOC` should also be set, too, as it was in my original patch (otherwise this will just happen again)
