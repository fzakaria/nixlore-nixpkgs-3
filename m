From: "jamtrott" <jamtrott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Thu, 07 Sep 2017 12:34:49 +0000
Message-ID: <28368.c327785825@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-327785825
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou, my pleasure.

- It is probably simpler to enable MPI by default, so I'm fine with that.
- I don't have a good answer to your second question.  I seem to recall having some problems with using the configureFlags attribute, although I can't remember the specifics.
- If you can switch to openblas, then that's great.

I look forward to seeing your pull request!
