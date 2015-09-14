From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: 0.9.4 -> 0.9.6
Date: Mon, 14 Sep 2015 21:07:21 +0000
Message-ID: <9859.c140206193@nixpkgs.nixlore.dev>
In-Reply-To: <9859@nixpkgs.nixlore.dev>
References: <9859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9859#issuecomment-140206193
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee, if anything github would be a more reliable source if there is any reason to change it.

@ebzzry Just a heads up that someone is probably going to complain about this being broken even though it isn't.  After 0.9.4+ the entire configuration syntax was overhauled so will break all existing configs.  The information is in the docs and the github wiki are both partially or completely outdated so I have an example config that I use: https://github.com/codyopel/dotfiles/blob/master/rtorrent.rc
