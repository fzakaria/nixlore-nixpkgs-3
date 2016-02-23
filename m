From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: fix syntax error during bootstrap
Date: Tue, 23 Feb 2016 17:51:15 +0000
Message-ID: <13395.c187816034@nixpkgs.nixlore.dev>
In-Reply-To: <13395@nixpkgs.nixlore.dev>
References: <13395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13395#issuecomment-187816034
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still bootstrapping here but I'm tempted to just push that to staging to unblock it. It passes the early error and I've seen it shrinking some RPATHs in my logs.
