From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Top-level nixpkgs-headless package set
Date: Fri, 08 Sep 2017 21:46:14 +0000
Message-ID: <29135.c328221477@nixpkgs.nixlore.dev>
In-Reply-To: <29135@nixpkgs.nixlore.dev>
References: <29135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29135#issuecomment-328221477
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that although USE flags are cool and all, I really don't want a combinatorial explosion of these optional package sets, so I'd rather roll the "no audio/video" into a single flag and start there, see how it works out, and then possibly start expanding to other flags like that, rather than front-loading a bunch of options folks might want to toggle. This seems like the one with the biggest bang for the buck.
