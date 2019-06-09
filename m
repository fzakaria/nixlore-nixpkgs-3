From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unison fails t build, citing 'Unbound value Gpointer.region_of_string' (nixOs 19.03)
Date: Sun, 09 Jun 2019 13:19:23 +0000
Message-ID: <61867.c500211645@nixpkgs.nixlore.dev>
In-Reply-To: <61867@nixpkgs.nixlore.dev>
References: <61867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61867#issuecomment-500211645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems fine on Hydra: https://hydra.nixos.org/job/nixos/release-19.03/nixpkgs.unison.x86_64-linux &ndash; I have no idea why your results differ, as you do claim to have sandboxing enabled.
