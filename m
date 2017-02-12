From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Sun, 12 Feb 2017 21:23:36 +0000
Message-ID: <20726.c279250307@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-279250307
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more threads about the same issue on other distros:

https://github.com/ValveSoftware/steam-for-linux/issues/4537#issuecomment-267264192
https://forums.opensuse.org/showthread.php/520922-Steam-libcrypto-error
http://steamcommunity.com/app/203160/discussions/0/343787920132866394/

They all fix it by removing the 32-bit libcrypto from steam-runtime, but why does that help?  Is the steam client 64-bit, and all the games they are testing 32?
