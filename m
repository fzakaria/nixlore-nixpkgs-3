From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISO boot: frequent graphics problems
Date: Sat, 06 Dec 2014 13:38:13 +0000
Message-ID: <4659.c65897210@nixpkgs.nixlore.dev>
In-Reply-To: <4659@nixpkgs.nixlore.dev>
References: <4659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4659#issuecomment-65897210
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, yes, giving a few most useful combinations might be best. Some people also report they need to blacklist `nouveau`.

By the way, I wonder if booting bootloader in text mode would be better
- I would like curses Qemu to work for NixOS tests at least with 
  a minimal ISO...
