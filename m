From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-shebangs: respect cross compilation for 18.09
Date: Wed, 05 Sep 2018 19:07:23 +0000
Message-ID: <46108.c418846388@nixpkgs.nixlore.dev>
In-Reply-To: <46108@nixpkgs.nixlore.dev>
References: <46108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46108#issuecomment-418846388
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should merge #43833 first just to make sure the changes work in all cases. I don't want to break patch shebangs in 18.09 (even if it looks harmless). This can be backported a little bit later.
