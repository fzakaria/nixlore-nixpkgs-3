From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki fails to start with No module named BeautifulSoup
Date: Sat, 18 Nov 2017 10:06:00 +0000
Message-ID: <31786.c345432058@nixpkgs.nixlore.dev>
In-Reply-To: <31786@nixpkgs.nixlore.dev>
References: <31786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31786#issuecomment-345432058
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in commit https://github.com/NixOS/nixpkgs/commit/c28911e0f99100b588b5392c9a9d86435957c2c6

I can see your channel is at https://github.com/NixOS/nixpkgs-channels/commit/9ea242c617 which does not contain this fix.

All you need is a `nix-channel --update`.
