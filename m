From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Tue, 13 Nov 2018 22:04:50 +0000
Message-ID: <48841.c438455852@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841#issuecomment-438455852
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay should be good to go now. python3 build is still failing because the cython dependency fails on python3. That is because I messed up the cython upgrade. Didn't test it on python3 where it now needs the pycodestyle dependency for tests. I'll fix that in a separate PR.

@Synthetica9 I had to switch the pname to capital instead, which you changed recently. That is because pypi lists it with the capital name. Why did you change it initially?
