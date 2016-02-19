From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: poor man's nix-option via package argument names
Date: Fri, 19 Feb 2016 23:23:47 +0000
Message-ID: <13132.c186448785@nixpkgs.nixlore.dev>
In-Reply-To: <13132@nixpkgs.nixlore.dev>
References: <13132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13132#issuecomment-186448785
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be useful but I have no idea on how to implement this. Somehow the tool would be able to intercept the evaluation of `uwsgi` just after the function call to get the value of all the arguments ?
