From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages/power: Fix build due to falsely declared dependency.
Date: Wed, 16 Mar 2016 22:48:15 +0000
Message-ID: <13959.c197591292@nixpkgs.nixlore.dev>
In-Reply-To: <13959@nixpkgs.nixlore.dev>
References: <13959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13959#issuecomment-197591292
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see there's still an error with Python 3.5 (but not 3.4). I've disable the tests, this should make it pass (I think the tests can't work because they want access to real power information).
