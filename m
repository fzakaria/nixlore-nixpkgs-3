From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy: Remove bootstrap python from closure
Date: Sat, 23 May 2020 10:51:12 +0000
Message-ID: <88454.c633025917@nixpkgs.nixlore.dev>
In-Reply-To: <88454@nixpkgs.nixlore.dev>
References: <88454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88454#issuecomment-633025917
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel much better about a simple `dontPatchShebangs` than trying to manually patch the shebangs correctly, it's not like these scripts are particularly useful to execute directly and if you want to do so I'd recommend using `pypy -m ...`.
