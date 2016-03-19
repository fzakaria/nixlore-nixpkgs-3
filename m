From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Sat, 19 Mar 2016 19:42:39 +0000
Message-ID: <13523.c198775949@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523#issuecomment-198775949
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I can imagine it takes quite some effort to get used to git. It's especially annoying if you have something that already works.
Anyway, I should have included the remote address there. I thought it would work like this.
So what I meant is that you have to pull the changes we made to your branch into your local branch.
Likely your remote is `origin`, so `git pull origin tortoisehg-3.7.1` should do the trick. 

This looks to be finished aside from the rebasing. I could just do the rebasing and push it and then we're done.
