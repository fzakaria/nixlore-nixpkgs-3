From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.z3-solver: init at 4.8.5.0
Date: Thu, 12 Sep 2019 04:41:06 +0000
Message-ID: <68430.c530661912@nixpkgs.nixlore.dev>
In-Reply-To: <68430@nixpkgs.nixlore.dev>
References: <68430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68430#issuecomment-530661912
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this duplicates the existing z3 python package. It should probably be renamed to z3-solver, since another completely unrelated package called z3 exists in PyPI, which may be confusing.
