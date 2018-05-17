From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] App::St: 1.1.2 -> 1.1.4
Date: Thu, 17 May 2018 19:16:47 +0000
Message-ID: <40680.c389978349@nixpkgs.nixlore.dev>
In-Reply-To: <40680@nixpkgs.nixlore.dev>
References: <40680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40680#issuecomment-389978349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40680&attempt_id=5857c2d8-dfe4-4d15-bc00-74cdf8b48a57)

Attempted: perlPackages.AppSt

Partial log (click to expand)
```
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gi7srz2q6hi1qasgsqjmwd6afpfyhpa-perl-App-St-1.1.4/lib  /nix/store/8gi7srz2q6hi1qasgsqjmwd6afpfyhpa-perl-App-St-1.1.4/bin
patching script interpreter paths in /nix/store/8gi7srz2q6hi1qasgsqjmwd6afpfyhpa-perl-App-St-1.1.4
checking for references to /build in /nix/store/8gi7srz2q6hi1qasgsqjmwd6afpfyhpa-perl-App-St-1.1.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/7m41hhy9j1mdbn8n6jazi1fj8v034p3z-perl-App-St-1.1.4-devdoc
gzipping man pages under /nix/store/7m41hhy9j1mdbn8n6jazi1fj8v034p3z-perl-App-St-1.1.4-devdoc/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7m41hhy9j1mdbn8n6jazi1fj8v034p3z-perl-App-St-1.1.4-devdoc
checking for references to /build in /nix/store/7m41hhy9j1mdbn8n6jazi1fj8v034p3z-perl-App-St-1.1.4-devdoc...
/nix/store/8gi7srz2q6hi1qasgsqjmwd6afpfyhpa-perl-App-St-1.1.4
```
