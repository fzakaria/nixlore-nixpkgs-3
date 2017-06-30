From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Fri, 30 Jun 2017 16:44:02 +0000
Message-ID: <19785.c312316797@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-312316797
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does indeed work! I still feel like having the environment set up before the shell starts is more natural, but I don't feel strongly, especially since it sounds like zsh upstream intends to have this functionality. Thanks for all your efforts!
