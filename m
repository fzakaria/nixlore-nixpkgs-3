From: "trishume" <trishume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Wed, 01 Jun 2016 19:29:41 +0000
Message-ID: <15862.c223099371@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-223099371
X-GitHub-Login: trishume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents as someone who runs a small NixOS VPS and isn't an expert at server admin: Some kind of way to enable good defaults like are in this PR would be very welcome since I'm not sure what to enable otherwise. Also wrappers of config file languages like the vhosts generator are something I really like since it limits the amount of config languages and documentation sites I have to learn to set up a NixOS VPS to just one, unlike the 10+ I need to set up a VPS with any other distro. Inline config strings are great for experts, not as nice for newbies, which is why having both is probably best.

I agree that it's probably best to maintain the existing semantics of the nginx module options though to avoid breaking things unnecessarily. I'd also be totally fine with this being a separate module, as long as it is in nikpkgs and has a searchable name including the substring "nginx" it is just as easy to find and use.
