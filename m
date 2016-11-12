From: "hakuch" <hakuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspcud: fix by updating the dependencies
Date: Sat, 12 Nov 2016 00:16:18 +0000
Message-ID: <20086.c260085408@nixpkgs.nixlore.dev>
In-Reply-To: <20086@nixpkgs.nixlore.dev>
References: <20086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20086#issuecomment-260085408
X-GitHub-Login: hakuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the problem seen by @sternenseemann. If we don't hear from @Zimmi48 in the next couple of days than I'll prepare a PR that reverts this change.

Also tagging @henrytill since he helped me with the initial PR that introduced these packages.
