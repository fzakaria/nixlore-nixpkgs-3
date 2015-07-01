From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapPythonPrograms: fix sys.argv[0] regression
Date: Wed, 01 Jul 2015 19:46:12 +0000
Message-ID: <8593.c117805068@nixpkgs.nixlore.dev>
In-Reply-To: <8593@nixpkgs.nixlore.dev>
References: <8593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8593#issuecomment-117805068
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I guess a smaller patch can be made by renaming $i to $f in magicalSedExpression :-)
