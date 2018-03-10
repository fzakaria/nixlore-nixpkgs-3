From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: Mark as broken on non-86_64 platforms
Date: Sat, 10 Mar 2018 10:41:13 +0000
Message-ID: <36642.c372020354@nixpkgs.nixlore.dev>
In-Reply-To: <36642@nixpkgs.nixlore.dev>
References: <36642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36642#issuecomment-372020354
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Master, f8926fbcc9e67ac5abc2a404db4c70acc05bea72, sandbox on, `nix-build --no-out-link '<nixpkgs>' -A pkgsi686Linux.gfortran6`, `/nix/store/1b75qmcvbcs7xpxmd5ckgi160wfa0m7y-gfortran-wrapper-6.4.0`

Am I doing somethig different from what you tried?
