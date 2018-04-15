From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 10:46:31 +0000
Message-ID: <38787.c381396748@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381396748
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh What's your opinion on inlining the rejected packages' expressions in the `sagenb` expression?

I think we should definitely first of all talk to upstream about whether they are willing the get rid of the outdated dependencies (`flask-openid`, `flask-oldsessions` and maybe `flask-autoindex`).
