From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: remove unsupported versions
Date: Tue, 13 Feb 2018 14:41:56 +0000
Message-ID: <34927.c365286503@nixpkgs.nixlore.dev>
In-Reply-To: <34927@nixpkgs.nixlore.dev>
References: <34927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34927#issuecomment-365286503
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still work needed on that PR. Make sure the evaluation works and all packages depending on older ruby versions are marked as broken.

One thing that might also be considered is to switch the default ruby version to 2.4 or 2.5. I'm expecting that this will bring a lot of regressions.
