From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warsaw-bin: init at 2.21.1.13
Date: Wed, 03 Jun 2020 15:34:02 +0000
Message-ID: <76636.c638275454@nixpkgs.nixlore.dev>
In-Reply-To: <76636@nixpkgs.nixlore.dev>
References: <76636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76636#issuecomment-638275454
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest patchelfUnstable I get:

```
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/fr6css6ghdj7ma1ds97i55m39digngp8-warsaw-bin-1.13.1.2/bin/warsaw/migratecache
  libstdc++.so.6 -> found: /nix/store/fr6css6ghdj7ma1ds97i55m39digngp8-warsaw-bin-1.13.1.2/lib/warsaw/libstdc++.so.6
setting RPATH to: /nix/store/fr6css6ghdj7ma1ds97i55m39digngp8-warsaw-bin-1.13.1.2/lib/warsaw
readelf: Warning: Section 0 has an out of range sh_link value of 1179403647
readelf: Warning: Section 1 has an out of range sh_link value of 1482886866
readelf: Warning: Section 2 has an out of range sh_link value of 479599
readelf: Warning: Section 3 has an out of range sh_link value of 697559045
readelf: Warning: Section 3 has an out of range sh_info value of 3296924160
readelf: Warning: Section 4 has an out of range sh_link value of 2416261861
readelf: Warning: Section 4 has an out of range sh_info value of 1386546738
readelf: Warning: Section 5 has an out of range sh_link value of 536809698
readelf: Warning: Section 5 has an out of range sh_info value of 251220186
readelf: Warning: Section 6 has an out of range sh_link value of 2009760658
readelf: Warning: Section 7 has an out of range sh_link value of 4280500703
readelf: Error: no .dynamic section in the dynamic segment
searching for dependencies of /nix/store/fr6css6ghdj7ma1ds97i55m39digngp8-warsaw-bin-1.13.1.2/lib/warsaw/wsbrmu.so
patchelf: no section headers. The input file is probably a statically linked, self-decompressing binary
``
