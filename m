From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "setup.sh introduce isELFExec, isELFDyn"
Date: Wed, 18 Sep 2019 15:41:00 +0000
Message-ID: <69028.c532743375@nixpkgs.nixlore.dev>
In-Reply-To: <69028@nixpkgs.nixlore.dev>
References: <69028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69028#issuecomment-532743375
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I think they're accurate. PIE's have `e_type`  `ET_DYN`?
