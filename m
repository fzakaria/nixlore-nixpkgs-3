From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Azure version of NixOS blob
Date: Mon, 26 Jun 2023 20:58:09 +0000
Message-ID: <36262.c1608246586@nixpkgs.nixlore.dev>
In-Reply-To: <36262@nixpkgs.nixlore.dev>
References: <36262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36262#issuecomment-1608246586
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Azure, years late to the party, has finally gained support for Public Gallery images. So, it has finally become feasible for one to upload a NixOS image, and for others to trivially use it.

However, I'm still not a fan of running anything with the official Azure agent on it, haven't worked on my custom agent in probably 18 months, and am going to lose interest again quickly if Azure still lacks support for ed25519 keys.

That said, I have it on my list, somewhere. But that shouldn't stop someone else from picking it up. I'd be happy to share any of my knowledge if someone does.
