From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 10:56:49 +0000
Message-ID: <38787.c381397348@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381397348
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should definitely first of all talk to upstream about whether they are willing the get rid of the outdated dependencies (flask-openid, flask-oldsessions and maybe flask-autoindex).

Agreed.

> What's your opinion on inlining the rejected packages' expressions in the sagenb expression?

That is one possibility that could work. It's like an overlay but in-tree and as we do for other, though smaller, applications. First, though, *I* would like to see a branch with a functioning `sage` / `sagenb`. With one change at a time it is very hard to see how it will end up.
