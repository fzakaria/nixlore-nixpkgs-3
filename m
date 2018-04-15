From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 13:00:26 +0000
Message-ID: <38787.c381404787@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381404787
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First, though, I would like to see a branch with a functioning sage / sagenb. With one change at a time it is very hard to see how it will end up.

I'd prefer to first incrementally upstream all the non-controversial changes because

- Many of them are useful with or without sage
- Its easier to review
- Its easier for me to polish the packages one-by-one
- Easier to deal with merge conflicts
- Big PRs tend to rot, especially in nixpkgs

I can then include the controversial ones (hopefully not many) in one PR together with sage itself if you prefer.
