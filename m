From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: rubygems 2.7.7 -> 3.0.3
Date: Tue, 30 Apr 2019 09:55:15 +0000
Message-ID: <60394.c487893549@nixpkgs.nixlore.dev>
In-Reply-To: <60394@nixpkgs.nixlore.dev>
References: <60394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60394#issuecomment-487893549
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais if the patches don't apply cleanly on the new branch then it's a bit easier to create a new branch and rebase the patches onto upstream's release in my experience. Assuming that the maintainer has access to the fork.

Since you are the maintainer in that case, I think the minimum would be for you to get access to the fork, or relocate the fork in a good location. And if you prefer to inline the patches inside of nixpkgs then I'm happy to defer to your opinion as well.
