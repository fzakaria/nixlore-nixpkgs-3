From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs does not find my home directory on non-nixos (solution: install nscd)
Date: Wed, 20 Apr 2016 08:31:02 +0000
Message-ID: <12335.c212325290@nixpkgs.nixlore.dev>
In-Reply-To: <12335@nixpkgs.nixlore.dev>
References: <12335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12335#issuecomment-212325290
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I was having the same problem and, following the advice here http://comments.gmane.org/gmane.linux.distributions.nixos/17480, I solved it by installing nscd:
`sudo apt-get install nscd`
Of course I presume that it's bad to install a dependency with another package manager and that the emacs package should be fixed instead but I don't know how to do that.

Thanks,
Théo
