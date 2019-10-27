From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2019.10.16 -> 2019.10.22
Date: Sun, 27 Oct 2019 05:17:44 +0000
Message-ID: <71602.c546662965@nixpkgs.nixlore.dev>
In-Reply-To: <71602@nixpkgs.nixlore.dev>
References: <71602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71602#issuecomment-546662965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice to reviewers: I don't think you can properly test python applications in nix-review because the nix shell environment it creates will mix python versions breaking the program at runtime.
