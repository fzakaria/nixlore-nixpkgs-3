From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Mon, 24 Jul 2017 12:23:41 +0000
Message-ID: <26974.c317405630@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-317405630
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that even after this PR merged (nixpkgs commit aad2a2132c4 for me), `ld-wrapper` invocations can still take 10 seconds of CPU time in bash for each executable for large Haskell projects.
