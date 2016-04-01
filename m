From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lammps: init at 2016-02-16 with serial and mpi builds
Date: Fri, 01 Apr 2016 21:14:52 +0000
Message-ID: <14377.c204567668@nixpkgs.nixlore.dev>
In-Reply-To: <14377@nixpkgs.nixlore.dev>
References: <14377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14377#issuecomment-204567668
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good to me, apart from a few stylistic points, which are only meant as suggestions.

Are you able to do sandboxed builds? If so, that'd lower the bar for merging; they are much better at exposing problems than travis-ci is (implicit assumptions & hidden state, mostly).
