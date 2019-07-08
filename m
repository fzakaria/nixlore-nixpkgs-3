From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Strip with --strip-unneeded to reduce binary size.
Date: Mon, 08 Jul 2019 09:09:09 +0000
Message-ID: <64427.c509144734@nixpkgs.nixlore.dev>
In-Reply-To: <64427@nixpkgs.nixlore.dev>
References: <64427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64427#issuecomment-509144734
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cleverca22/thermostat_firmware/blob/master/Makefile#L24-L29
https://github.com/cleverca22/thermostat_firmware/blob/master/Makefile#L55-L56
these are some commands i was using back when every single byte in my ELF file mattered, and i needed to know where it was all going
if you revert back to the x86 version of the tools (`size`, nm` and `objdump`), you could get a report of where all of the size within each chromium binary is going, and where they differ
