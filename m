From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx: 1.7.9 -> 1.8.2
Date: Tue, 23 Oct 2018 20:04:08 +0000
Message-ID: <48841.c432398194@nixpkgs.nixlore.dev>
In-Reply-To: <48841@nixpkgs.nixlore.dev>
References: <48841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48841#issuecomment-432398194
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python3 build fails because the dependency `pycodestyle` fails. That bisecting puts the cause of that at the upgrade from python 3.6.6 to python 3.6.7 (241bab3a5ed2f21d544dc66144f08f9ae203beb4).
