From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env ignores NIX_PATH and -I
Date: Sun, 03 Mar 2013 17:15:00 +0000
Message-ID: <352.c14350418@nixpkgs.nixlore.dev>
In-Reply-To: <352@nixpkgs.nixlore.dev>
References: <352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352#issuecomment-14350418
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Mar 03, 2013 at 02:58:14AM -0800, Florian Friesdorf wrote:

> from nix-env man page:
>
> ```
>        -I path
>            Add a path to the Nix expression search path. This option may be
>            given multiple times. See the NIX_PATH environment variable for
>            information on the semantics of the Nix search path. Paths added
>            through -I take precedence over NIX_PATH.
> ```
Right, that's for nix code referencing '<nixpkgs>', or '<whatever>'. But that's
not where nix-env looks for files.
