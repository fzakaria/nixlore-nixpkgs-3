From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] petsc: init at 3.7.6
Date: Thu, 07 Sep 2017 11:52:42 +0000
Message-ID: <28368.c327777039@nixpkgs.nixlore.dev>
In-Reply-To: <28368@nixpkgs.nixlore.dev>
References: <28368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28368#issuecomment-327777039
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamtrott : thanks for this package; I'm currently looking at adding MPI support and have a few questions:
- is it ok for you if we add openmpi support by default or do you want it to be optional?
- any reason why using configureFlagsArray inside the preconfigure script and not using the configureFlags attribute?
- I can also try to make use of openblas as suggested by @knedlsepp if you agree
