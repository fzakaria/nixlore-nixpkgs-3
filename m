From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Fri, 16 Jan 2015 23:11:21 +0000
Message-ID: <4561.c70337783@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-70337783
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Special case for every package where the ELisp is not the main bit. Honestly, there aren't that many packages which also ship ELisp so it should be easy to do by hand.
