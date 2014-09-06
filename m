From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add luna cpp build for eclipse
Date: Sat, 06 Sep 2014 08:49:26 +0000
Message-ID: <3980.c54706716@nixpkgs.nixlore.dev>
In-Reply-To: <3980@nixpkgs.nixlore.dev>
References: <3980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3980#issuecomment-54706716
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't use md5. Use nix-prefetch-url to obtain the SHA256.
