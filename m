From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgraded termite to v8, and its dependency vte to v0.38.0
Date: Tue, 28 Oct 2014 19:55:52 +0000
Message-ID: <4237.c60820615@nixpkgs.nixlore.dev>
In-Reply-To: <4237@nixpkgs.nixlore.dev>
References: <4237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4237#issuecomment-60820615
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see about five packages depending on `gnome3.vte` (counted direct references from `all-packages.nix`).

So now we will be using three different vte versions. Since they are quite used outside of gnome as well, maybe it would be better to keep them separate from gnomes, all three branches next to each other.
