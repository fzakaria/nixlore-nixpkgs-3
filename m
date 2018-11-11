From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closh init at 0.2.2
Date: Sun, 11 Nov 2018 23:03:00 +0000
Message-ID: <44636.c437713752@nixpkgs.nixlore.dev>
In-Reply-To: <44636@nixpkgs.nixlore.dev>
References: <44636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44636#issuecomment-437713752
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to do few changes, after the lumo commit, I realized that it's smarter to add npm deps into the node-packages file, so that the endpoints are shared among more packages. I think in this case, I need to check with the closh peeps, I know exactly why you're getting it, it's a runtime error on closh. I need to see if it's compatible with lumo 1.9.0, since new lumo was only released few days ago.
