From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use avr-gcc
Date: Fri, 18 Jun 2021 09:02:20 +0000
Message-ID: <48205.c863881713@nixpkgs.nixlore.dev>
In-Reply-To: <48205@nixpkgs.nixlore.dev>
References: <48205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48205#issuecomment-863881713
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue can be closed. Executing `nix-shell -p pkgsCross.avr.buildPackages.gcc --run 'avr-gcc -mmcu=atmega8 main.c'` with the above `main.c` file on Linux creates an a.out file. This was probably fixed in #48286.
Reopen if this is still an issue.
