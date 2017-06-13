From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghost: init at 0.11.9
Date: Tue, 13 Jun 2017 00:16:26 +0000
Message-ID: <24936.c307970343@nixpkgs.nixlore.dev>
In-Reply-To: <24936@nixpkgs.nixlore.dev>
References: <24936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24936#issuecomment-307970343
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still think 11K lines for a single package is way too much.

The repo is a commons, so there has to be a reasonable payoff for each line added. This proposal falls short of that by far. Consider that 20 package expressions of this size would add more lines than is required to describe the entire open source Haskell ecosystem (thousands of packages).
