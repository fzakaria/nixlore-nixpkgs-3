From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: embedded libsnappyjava.so has unresolvable dynamic link to libstdc++.so
Date: Thu, 11 Feb 2016 17:11:13 +0000
Message-ID: <12897.c182962044@nixpkgs.nixlore.dev>
In-Reply-To: <12897@nixpkgs.nixlore.dev>
References: <12897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12897#issuecomment-182962044
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, sorry it took me so long, but I had to first figure out how to replace the "nixos" channel system-wide,--which is notably absent from nixos manual, btw--then rebuild a lot of packages from source as a result. Here's the pull request:

https://github.com/NixOS/nixpkgs/pull/12941

Please advise on whether it's safer/better to include the libc path as well (they seem to be already handeld) or if just the gcc libs will suffice.
