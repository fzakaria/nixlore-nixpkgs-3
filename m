From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Fetch sources
Date: Fri, 09 Feb 2018 15:20:53 +0000
Message-ID: <34755.c364463320@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755#issuecomment-364463320
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two questions:
1. why require `-f .` by default
2. Why do you use fetchSource in mplayer.nix when the codecs_src attribute cannot be accessed by the update script anyway ?
