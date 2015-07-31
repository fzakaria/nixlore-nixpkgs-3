From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tig: fails to run on Darwin
Date: Fri, 31 Jul 2015 09:14:07 +0000
Message-ID: <8660.c126617979@nixpkgs.nixlore.dev>
In-Reply-To: <8660@nixpkgs.nixlore.dev>
References: <8660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8660#issuecomment-126617979
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to checkout the tag for 2.1.1 in your tig clone and `configure --prefix... && make && make install` from there? Does it fail like when installing via `nix-env`?
