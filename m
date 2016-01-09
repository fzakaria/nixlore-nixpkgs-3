From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: introduce system.nixosLabel support
Date: Sat, 09 Jan 2016 15:00:13 +0000
Message-ID: <10996.c170245391@nixpkgs.nixlore.dev>
In-Reply-To: <10996@nixpkgs.nixlore.dev>
References: <10996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10996#issuecomment-170245391
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't do a thing unless a user (or something else) sets that option.
I think you should merge it and just revert in the (unlikely, since I've
been using it for months) case the cleanup commit breaks something.
