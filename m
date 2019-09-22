From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Sun, 22 Sep 2019 09:03:51 +0000
Message-ID: <61867.c533863143@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-533863143
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems fine on Hydra for darwin as well: https://hydra.nixos.org/job/nixpkgs/trunk/unison.x86_64-darwin  https://hydra.nixos.org/job/nixpkgs/nixpkgs-19.03-darwin/unison.x86_64-darwin
