From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape 0.92.3 failing to build an Darwin with "Argument list too long"
Date: Thu, 19 Apr 2018 23:29:00 +0000
Message-ID: <39175.c382911972@nixpkgs.nixlore.dev>
In-Reply-To: <39175@nixpkgs.nixlore.dev>
References: <39175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39175#issuecomment-382911972
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens to quite a few CMake derivations. Might be related to:
https://github.com/xianyi/OpenBLAS/issues/855
