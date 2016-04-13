From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Post-closure-size glibc question
Date: Wed, 13 Apr 2016 12:15:30 +0000
Message-ID: <14655.c209401386@nixpkgs.nixlore.dev>
In-Reply-To: <14655@nixpkgs.nixlore.dev>
References: <14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14655#issuecomment-209401386
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can `nix-build -A glibc.all`; that shows and symlinks all the outputs. This I left as it was before the branch, as I didn't get convinced enough about an alternative approach.
