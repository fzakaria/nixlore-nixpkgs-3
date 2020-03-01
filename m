From: "AndreaCorallo" <AndreaCorallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libgccjit (for trying gccemacs)
Date: Sun, 01 Mar 2020 08:24:32 +0000
Message-ID: <75288.c593070035@nixpkgs.nixlore.dev>
In-Reply-To: <75288@nixpkgs.nixlore.dev>
References: <75288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75288#issuecomment-593070035
X-GitHub-Login: AndreaCorallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I know nothing of nix but I think you could add a `--prefix` option to the libgccjit configure to have the `make install` install it in the directory you want.
