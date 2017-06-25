From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: fix gnome printing dialog crash
Date: Sun, 25 Jun 2017 09:31:43 +0000
Message-ID: <25518.c310892421@nixpkgs.nixlore.dev>
In-Reply-To: <25518@nixpkgs.nixlore.dev>
References: <25518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25518#issuecomment-310892421
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still a problem? `nix-shell -p firefox-bin --pure --run 'firefox'` (also for `firefox`) works for me with a recent master.
