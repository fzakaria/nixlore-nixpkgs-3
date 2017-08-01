From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: 5.6 -> 5.8
Date: Tue, 01 Aug 2017 07:38:10 +0000
Message-ID: <27636.c319293058@nixpkgs.nixlore.dev>
In-Reply-To: <27636@nixpkgs.nixlore.dev>
References: <27636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27636#issuecomment-319293058
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. if you wanted to build pypy with pypy: `pypy.override { python = pypy; }`
But that case should be fixed by the latest commit.
