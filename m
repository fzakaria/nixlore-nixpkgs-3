From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Add enableBootLibPIC option.
Date: Wed, 27 Sep 2017 07:23:55 +0000
Message-ID: <29829.r65447193@nixpkgs.nixlore.dev>
In-Reply-To: <29829@nixpkgs.nixlore.dev>
References: <29829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29829#pullrequestreview-65447193
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like such a niche use-case that I don't want to support it in Nixpkgs, really, especially considering the fact that the patches are so long and repetitive and error-prone. IMHO, users who want this feature should implement it in their local setup by way of `override`. Also, I don't believe that we would ever offer a binary cache for any package sets with that feature enabled.
