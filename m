From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: don't chmod u+s, otherwise Nix build fails
Date: Wed, 05 Jul 2017 15:33:05 +0000
Message-ID: <27153.c313139503@nixpkgs.nixlore.dev>
In-Reply-To: <27153@nixpkgs.nixlore.dev>
References: <27153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27153#issuecomment-313139503
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the bits have always been erased in the moment nix registers final store outputs.
