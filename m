From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest: Revert "4.6.5 -> 5.1.0 in case of Python 3"
Date: Tue, 10 Sep 2019 18:02:16 +0000
Message-ID: <68436.c530053013@nixpkgs.nixlore.dev>
In-Reply-To: <68436@nixpkgs.nixlore.dev>
References: <68436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68436#issuecomment-530053013
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, python doesn't handle mutliple versions well, since they have to coexist in the same environment. There should only ever be a single version of a package for an interpreter version.
