From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 06:36:47 +0000
Message-ID: <27195.c313599797@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313599797
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that *could* be worked around by using symlinks to an empty directory in nix store (shared fixed-output build).  Or one could try to silence fish somehow :-)
