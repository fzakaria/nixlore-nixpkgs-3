From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: fix formatting of option examples
Date: Sat, 04 Jul 2015 16:04:01 +0000
Message-ID: <8630.c118527017@nixpkgs.nixlore.dev>
In-Reply-To: <8630@nixpkgs.nixlore.dev>
References: <8630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8630#issuecomment-118527017
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think this is really problem with how examples are formated in nixos options, bigger problem is that documentation generator does not have (yet) support for correctly displaying attribute sets, and that's something that should be fixed.
