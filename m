From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde-frameworks-5.3.0 / plasma-5.0.2
Date: Sun, 12 Oct 2014 18:18:31 +0000
Message-ID: <4459.c58814257@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459#issuecomment-58814257
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reflected on this more, and I've decided that the tooling I've built is the wrong level of abstraction for several reasons:
- Missing dependency detection, as I mentioned above
- Collaboration is difficult. I can share the final results of my efforts with you all, but it's very hard to share the packaging effort.
- The generated Nix expressions aren't idiomatic Nix, which makes it difficult for people unfamiliar with my tools to work on them. That makes collaboration difficult, too.
  In short, I'm closing this now. I'll be back when I've improved my tools!
