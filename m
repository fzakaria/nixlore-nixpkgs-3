From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-up: not a python package
Date: Sat, 07 Jan 2017 08:01:23 +0000
Message-ID: <21710.c271069783@nixpkgs.nixlore.dev>
In-Reply-To: <21710@nixpkgs.nixlore.dev>
References: <21710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21710#issuecomment-271069783
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, by default the tests are run in the source dir. This works for most packages but sometimes tests need to be run in `$out`.
