From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam broken with radeon (foss) drivers
Date: Mon, 27 Jul 2015 22:00:38 +0000
Message-ID: <9003.c125355188@nixpkgs.nixlore.dev>
In-Reply-To: <9003@nixpkgs.nixlore.dev>
References: <9003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9003#issuecomment-125355188
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `~/.local/share/Steam` and `~/.steam*` , applied https://github.com/abbradar/nixpkgs/commit/9f6005d8d2095ed4c3303f457f14220ae0e79d07 and steam works fine. I've also tested the first game. Should be safe to merge, what do you think?
