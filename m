From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builds started failing on Hydra's new hash-named x86 machines
Date: Mon, 08 Jul 2019 19:06:09 +0000
Message-ID: <64126.c509352556@nixpkgs.nixlore.dev>
In-Reply-To: <64126@nixpkgs.nixlore.dev>
References: <64126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64126#issuecomment-509352556
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the filesystem layout, and `/` is now a zfs filesystem of its own, with no layering. I'll be re-launching the aarch64 and x86 builders with this new mechanism.
