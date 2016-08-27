From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: Unable to run double nested bundler
Date: Sat, 27 Aug 2016 13:57:17 +0000
Message-ID: <18010.c242918673@nixpkgs.nixlore.dev>
In-Reply-To: <18010@nixpkgs.nixlore.dev>
References: <18010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18010#issuecomment-242918673
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm, I noticed that ruby programs with bundlerEnv installed in the user environment would break horribly - I haven't tried with your patch but that sounds like it would fix that particular breakage, so I'm all for it!
