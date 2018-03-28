From: "edom" <edom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Wed, 28 Mar 2018 17:30:18 +0000
Message-ID: <6860.c376969723@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-376969723
X-GitHub-Login: edom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this by creating a directory containing a symbolic link to `/usr/lib/x86_64-linux-gnu/libasound.so.2` and adding that directory to `LD_LIBRARY_PATH`.
