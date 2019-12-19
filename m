From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfuzz: init at 2.4.2
Date: Thu, 19 Dec 2019 20:57:18 +0000
Message-ID: <76058.c567673817@nixpkgs.nixlore.dev>
In-Reply-To: <76058@nixpkgs.nixlore.dev>
References: <76058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76058#issuecomment-567673817
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your original expression had `python3Packages`, which is aliased to python37Packages.

That means for python2, it was actually building and propagating the python37 interpreter for the python2 package
