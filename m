From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Fix #78803
Date: Wed, 04 Mar 2020 00:31:34 +0000
Message-ID: <81475.c594242949@nixpkgs.nixlore.dev>
In-Reply-To: <81475@nixpkgs.nixlore.dev>
References: <81475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81475#issuecomment-594242949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only the first use should include `:?` since if the variable does not exist, the execution will stop there.

Fixed that.
