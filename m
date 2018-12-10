From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.tlslite-ng: init at 0.7.5, migrate tlslite references to it, delete tlslite
Date: Mon, 10 Dec 2018 11:14:03 +0000
Message-ID: <51664.c445780168@nixpkgs.nixlore.dev>
In-Reply-To: <51664@nixpkgs.nixlore.dev>
References: <51664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51664#issuecomment-445780168
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's wise to leave a security-relevant package in that it is expected to remain unmaintained..
We should at least have a comment explaining *why* the package is broken (and should not be used), or perhaps alias the old package name over.
