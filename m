From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim doesn't set $MYVIMRC
Date: Wed, 07 Feb 2018 04:12:42 +0000
Message-ID: <34215.c363651802@nixpkgs.nixlore.dev>
In-Reply-To: <34215@nixpkgs.nixlore.dev>
References: <34215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34215#issuecomment-363651802
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VIMINIT is an ex command and thus MYVIMRC isn't set anyway. Thus current status is to expected and seems conform to vim behavior. I should just get home-manager to generate the init.vim to have $MYVIMRC set so closing this.
