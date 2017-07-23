From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.setuptools_scm: 1.15.0 -> 1.15.6
Date: Sun, 23 Jul 2017 10:26:50 +0000
Message-ID: <25581.c317243393@nixpkgs.nixlore.dev>
In-Reply-To: <25581@nixpkgs.nixlore.dev>
References: <25581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25581#issuecomment-317243393
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `mercurial` is implemented in Python. We still need to properly isolate Python applications like `mercurial`.
