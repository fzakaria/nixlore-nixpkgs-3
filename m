From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Thu, 27 Jul 2017 19:54:26 +0000
Message-ID: <27672.r52767638@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#pullrequestreview-52767638
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm probably missing something. But wouldn't the issues with setting `NIX_*FLAGS` during a build be solved by having the wrappers look at both the salted and unsalted versions of the environment variables?
