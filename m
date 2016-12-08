From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There needs to be an automated tool to harvest the NVD vulnerability database and match it with the current nixpkgs tree.
Date: Thu, 08 Dec 2016 02:38:25 +0000
Message-ID: <20176.c265637216@nixpkgs.nixlore.dev>
In-Reply-To: <20176@nixpkgs.nixlore.dev>
References: <20176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20176#issuecomment-265637216
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously the -applying- patches part is very complicated to get right 100% of the time, but:

1. The first step - automatic, immediate notification - is MUCH more achievable
2. Automatic notification is useful entirely by itself without any automatic patch application
3. If even a fraction of patches can be successfully applied automatically, [that's better than nothing, and is still useful and likely worth the effort](https://en.wikipedia.org/wiki/False_dilemma) (couldn't resist)
