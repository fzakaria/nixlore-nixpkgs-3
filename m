From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: Unable to run double nested bundler
Date: Fri, 26 Aug 2016 13:35:35 +0000
Message-ID: <18010.c242736982@nixpkgs.nixlore.dev>
In-Reply-To: <18010@nixpkgs.nixlore.dev>
References: <18010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18010#issuecomment-242736982
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice digging. In 90f130bd20f68a9b4ae8fa2056f794e23a433b1d I also applied the patch in case one of the bundlerEnv exposes `bin/bundle` as well, let me know what you think.
