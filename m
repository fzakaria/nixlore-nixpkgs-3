From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkl: install liblkl.so and liblkl-hijack.so
Date: Tue, 12 Feb 2019 12:11:07 +0000
Message-ID: <55070.c462736104@nixpkgs.nixlore.dev>
In-Reply-To: <55070@nixpkgs.nixlore.dev>
References: <55070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55070#issuecomment-462736104
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if it could reuse the kernel building machinery (to allow overriding the config etc).

I had added test support here
https://github.com/teto/nixpkgs/commit/57cafb9bdf3e399020251f0a299c3e98dedcfb25

and in another commit, I was generating the .pc files (for pkg-config) but not sure where, I can look for it if there is interest
