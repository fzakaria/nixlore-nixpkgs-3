From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing commands: gcov, gcc-ar, gcc-ranlib and others
Date: Wed, 29 Apr 2020 01:12:42 +0000
Message-ID: <86272.c620935657@nixpkgs.nixlore.dev>
In-Reply-To: <86272@nixpkgs.nixlore.dev>
References: <86272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86272#issuecomment-620935657
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get access to these through `gcc.cc` and `clang.cc`. Maybe we should switch these so that "unwrapped" gcc is "gcc" and "wrapped" gcc is known as "gcc-wrapped".
