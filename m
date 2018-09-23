From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating plan9port
Date: Sun, 23 Sep 2018 03:19:45 +0000
Message-ID: <47067.c423788835@nixpkgs.nixlore.dev>
In-Reply-To: <47067@nixpkgs.nixlore.dev>
References: <47067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47067#issuecomment-423788835
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this also seems to be an issue building what is in master, so, it has nothing to do with my change. Just do `nix-env -f  /home/brandon/workspace/nixpkgs -iA plan9port ` for whatever version of nixpkgs you have. I guess, ideally, to reproduce this we'd want to use the same commit # that was used when the package was originally built.
