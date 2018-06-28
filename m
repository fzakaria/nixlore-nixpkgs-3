From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedgnuplot: init at 1.49
Date: Thu, 28 Jun 2018 16:02:20 +0000
Message-ID: <42668.c401086207@nixpkgs.nixlore.dev>
In-Reply-To: <42668@nixpkgs.nixlore.dev>
References: <42668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42668#issuecomment-401086207
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42668&attempt_id=2016ffaf-9ec6-425c-b35a-656b5021da50)

Attempted: feedgnuplot

Partial log (click to expand)
```
Moving /nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49/share/man/man3 to /nix/store/gcas0c13wng2jqfw7vmhfrmn3z9hi20l-perl-feedgnuplot-1.49-devdoc/share/man/man3
rmdir: failed to remove '/nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49/share/man': Directory not empty
gzipping man pages under /nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49/lib  /nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49
gzipping man pages under /nix/store/gcas0c13wng2jqfw7vmhfrmn3z9hi20l-perl-feedgnuplot-1.49-devdoc/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/gcas0c13wng2jqfw7vmhfrmn3z9hi20l-perl-feedgnuplot-1.49-devdoc
/nix/store/d1021mhbmwx9iijd2rp3nkwv0vlvl79v-perl-feedgnuplot-1.49
```
