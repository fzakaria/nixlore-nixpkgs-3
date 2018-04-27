From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35, python36: fix reading large files on darwin
Date: Fri, 27 Apr 2018 21:49:48 +0000
Message-ID: <39627.c385103016@nixpkgs.nixlore.dev>
In-Reply-To: <39627@nixpkgs.nixlore.dev>
References: <39627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39627#issuecomment-385103016
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And python2 is not affected. I checked with dtruss and it doesn't seem to call the read syscall.
