From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barony: init at 2.0.5
Date: Tue, 06 Jun 2017 09:10:47 +0000
Message-ID: <25432.c306427814@nixpkgs.nixlore.dev>
In-Reply-To: <25432@nixpkgs.nixlore.dev>
References: <25432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25432#issuecomment-306427814
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it touches all the places where the game loads data files, which is all over the code. I've PRed the changes upstream, and they got accepted then reverted again because of some merging issues — they should be in the next release though and I'll remove the patch from the package once that happens.
