From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zafiro-icons: init at 0.7.2
Date: Tue, 20 Nov 2018 16:18:41 +0000
Message-ID: <50844.c440332673@nixpkgs.nixlore.dev>
In-Reply-To: <50844@nixpkgs.nixlore.dev>
References: <50844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50844#issuecomment-440332673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50844&attempt_id=c03ce0cc-899e-435c-a362-fea9a9ffd94d)

Attempted: zafiro-icons

Partial log (click to expand)
```
glibPreInstallPhase
installing
gtk-update-icon-cache: Cache file created successfully.
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xc4lm8xx6rdr6mnm8rcwmhmgyqk8vyia-zafiro-icons-0.7.2
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xc4lm8xx6rdr6mnm8rcwmhmgyqk8vyia-zafiro-icons-0.7.2
checking for references to /build in /nix/store/xc4lm8xx6rdr6mnm8rcwmhmgyqk8vyia-zafiro-icons-0.7.2...
/nix/store/xc4lm8xx6rdr6mnm8rcwmhmgyqk8vyia-zafiro-icons-0.7.2
```
