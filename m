From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Mon, 22 Feb 2016 06:46:13 +0000
Message-ID: <13134.c187039053@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-187039053
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for `systemPackages` it's nix-env's own buildEnv that matters, and that one isn't in the nixpkgs repo.
