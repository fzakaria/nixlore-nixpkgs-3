From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add config option to generate global vimrc
Date: Mon, 02 Jun 2014 18:21:43 +0000
Message-ID: <959.c44872992@nixpkgs.nixlore.dev>
In-Reply-To: <959@nixpkgs.nixlore.dev>
References: <959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/959#issuecomment-44872992
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All that means is that when vim is installed as a system package, users will get it with the system configuration. If they install it in their profile they decide the config.
Either way should use the same expression...
