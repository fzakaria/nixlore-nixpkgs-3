From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awstats: add tools directory
Date: Tue, 30 Jan 2018 10:27:49 +0000
Message-ID: <34397.c361549889@nixpkgs.nixlore.dev>
In-Reply-To: <34397@nixpkgs.nixlore.dev>
References: <34397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34397#issuecomment-361549889
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would put them in `$out/share/awstats` so they will end up in `/run/current-system/sw/share/awstats` on the system, when installed.
