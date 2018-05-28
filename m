From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freecad: 0.16.6712 -> 0.17
Date: Mon, 28 May 2018 20:08:40 +0000
Message-ID: <41139.c392596148@nixpkgs.nixlore.dev>
In-Reply-To: <41139@nixpkgs.nixlore.dev>
References: <41139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41139#issuecomment-392596148
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have packaged the MED file lib. I'm not certain though if the category is correct, esp. as there are some user space utils installed with it.

Things that still need to be done:

- [x] Don't install the test files to bin for lib med file
- [x] Run those tests if possible
- [x] Exposed used MPI implementation
- [ ] optional: expose med file optional dependencies (mpi, python, fortran)
