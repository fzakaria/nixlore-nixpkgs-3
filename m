From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: @handle in lib/maintainers.nix must be a github username
Date: Wed, 07 Sep 2016 16:58:01 +0000
Message-ID: <18352.c245347469@nixpkgs.nixlore.dev>
In-Reply-To: <18352@nixpkgs.nixlore.dev>
References: <18352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18352#issuecomment-245347469
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also really appreciate it when handles match github usernames, but if we're not going to require that they match, something like [shlevy's hashmap suggestion](https://github.com/NixOS/nixpkgs/issues/18352#issuecomment-244905440) seems like a decent compromise.  Perhaps in conjunction with a [`.mailmap` file](https://git-scm.com/docs/git-check-mailmap)?
