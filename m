From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest: Revert "4.6.5 -> 5.1.0 in case of Python 3"
Date: Tue, 10 Sep 2019 18:58:23 +0000
Message-ID: <68436.c530074331@nixpkgs.nixlore.dev>
In-Reply-To: <68436@nixpkgs.nixlore.dev>
References: <68436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68436#issuecomment-530074331
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a mass rebuild. The far majority of packages are already compatible or have been adjusted. Those that need fixing can be done now and backported to 19.09. Also, reverting will break other packages.
