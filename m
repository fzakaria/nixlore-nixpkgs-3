From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbgui: init at 0.9.0.1
Date: Thu, 23 Nov 2017 10:23:52 +0000
Message-ID: <31959.c346579875@nixpkgs.nixlore.dev>
In-Reply-To: <31959@nixpkgs.nixlore.dev>
References: <31959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31959#issuecomment-346579875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the error message I assume it tries to access `/etc/protocols` or `/etc/services`.
There is very ugly workaround for that: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L2386
Maybe the test can be patched to disable that or if it is a single test it can be skipped.
