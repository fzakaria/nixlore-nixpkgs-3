From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix Xpdf on darwin
Date: Thu, 01 Mar 2018 17:34:29 +0000
Message-ID: <36177.c369668565@nixpkgs.nixlore.dev>
In-Reply-To: <36177@nixpkgs.nixlore.dev>
References: <36177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36177#issuecomment-369668565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36177&attempt_id=ded7c681-4598-48de-a7fd-ab499755c8de)

Partial log (click to expand)
```
shrinking /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00/bin/pdftoppm
shrinking /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00/bin/pdftopng
shrinking /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00/bin/pdftohtml
gzipping man pages under /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00/bin 
patching script interpreter paths in /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00
checking for references to /tmp/nix-build-xpdf-4.00.drv-0 in /nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00...
postPatchMkspecs
/nix/store/rnffzbamnzmycrqbsbrwxn2vyi6q9x4w-xpdf-4.00
```
