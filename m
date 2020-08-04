From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add huggingface's tokenizers Python library
Date: Tue, 04 Aug 2020 21:40:44 +0000
Message-ID: <87059.c668838979@nixpkgs.nixlore.dev>
In-Reply-To: <87059@nixpkgs.nixlore.dev>
References: <87059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87059#issuecomment-668838979
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the build is failing right now due to a problem with a dependency/platform interaction, -- please see #94682 for some partial diagnosis -- I believe `tokenizers`' python binding is already packaged as, e.g., `python38Packages.tokenizers`.  If I am right about what you are looking for, [python-modules/tokenizers/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tokenizers/default.nix) may be of interest.
