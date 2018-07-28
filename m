From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] jetbrains.editors: 2018.1.x -> 2018.2 (upgrade using the script)
Date: Sat, 28 Jul 2018 19:40:36 +0000
Message-ID: <44118.c408630583@nixpkgs.nixlore.dev>
In-Reply-To: <44118@nixpkgs.nixlore.dev>
References: <44118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44118#issuecomment-408630583
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on top of #44064 and fixed issue with gdb. It was resolved exactly the same way as with lldb, few lines above, by patching zlib... figured that the hard way.

I am using the clion now, trying to see if anything else is broken.
