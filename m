From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 12:12:57 +0000
Message-ID: <38642.c379730565@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379730565
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I install this so that the guake binary appears in $HOME/.nix-profile/bin? Running:

```bash
cd nixpkgs/pkgs/applications/misc/guake
nix-env -if default.nix
```

returns:

```bash
error: cannot auto-call a function that has an argument without a default value ('stdenv')
```

but to my knowledge `nix-env -if` is how I'm meant to do this installation.
