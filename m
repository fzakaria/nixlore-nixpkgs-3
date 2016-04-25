From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: add version 1.9
Date: Mon, 25 Apr 2016 16:52:35 +0000
Message-ID: <14976.c214439497@nixpkgs.nixlore.dev>
In-Reply-To: <14976@nixpkgs.nixlore.dev>
References: <14976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14976#issuecomment-214439497
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Format the commits in the following way:
> 
> (pkg-name | service-name): (from -> to | init at version | refactor | etc)

While we discussed it before, I like to bring it up again. Why do you want to have the older version in Nixpkgs? If you need it, you can add it to your expression. I suppose you also have somewhere a file you share between specific expressions, or say a repository you share between coworkers?

I'm not opposed to having it in here because I think it can be useful, but as we're not building binaries and the expression is the same as for current versions of numpy I don't really see the use.
