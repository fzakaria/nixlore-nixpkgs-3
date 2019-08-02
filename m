From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.3 -> 2.2.5
Date: Fri, 02 Aug 2019 15:46:07 +0000
Message-ID: <64302.c517750145@nixpkgs.nixlore.dev>
In-Reply-To: <64302@nixpkgs.nixlore.dev>
References: <64302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64302#issuecomment-517750145
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking a bit about it, adding an update script is better than revendoring `Gemfile` and `Gemfile.lock`. See #65800 (need some feedback!)
