From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python-gnutls fixed + various new python libraries
Date: Sun, 07 Aug 2016 17:05:54 +0000
Message-ID: <15949.c238094411@nixpkgs.nixlore.dev>
In-Reply-To: <15949@nixpkgs.nixlore.dev>
References: <15949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15949#issuecomment-238094411
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure was due to python-gnutls not being available for py3k:
https://github.com/AGProjects/python-gnutls/issues/2

Now it works (in python2.7).
