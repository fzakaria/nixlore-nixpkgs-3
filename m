From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] broot: 0.10.2 -> 0.11.8
Date: Fri, 10 Jan 2020 17:20:50 +0000
Message-ID: <77415.c573126648@nixpkgs.nixlore.dev>
In-Reply-To: <77415@nixpkgs.nixlore.dev>
References: <77415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77415#issuecomment-573126648
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this tool has some hardcoded `/bin` paths [1] which don't work on NixOS.

[1]
https://github.com/Canop/broot/blob/d6d3face3677b133e04a515ef0816603733cf111/src/verb_store.rs#L94
