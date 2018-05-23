From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fplll: 5.2.0 -> 5.2.1, pythonPackages.fpylll: 0.3.0dev -> 0.4.0dev
Date: Wed, 23 May 2018 15:17:53 +0000
Message-ID: <40995.c391386399@nixpkgs.nixlore.dev>
In-Reply-To: <40995@nixpkgs.nixlore.dev>
References: <40995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40995#issuecomment-391386399
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add a patch to fix the README encoding for python3 (https://github.com/fplll/fpylll/issues/121).

@grahamcOfBorg build python2Packages.fpylll python3Packages.fpylll
