From: "tkonolige" <tkonolige@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] petsc: 3.8.4 -> 3.10.3
Date: Thu, 11 Jul 2019 17:13:57 +0000
Message-ID: <55358.c510574091@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358#issuecomment-510574091
X-GitHub-Login: tkonolige
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to parametrize these packages by which MPI implementation they use instead of hardcoding openmpi?

It would also be nice to have debugging be optional.

Also, the PETSc developers recommend compiling with `-O3`.
