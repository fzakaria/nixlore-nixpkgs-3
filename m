From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing unfree with nix-env -i <package> -f <somefile> does not display the unfree warning
Date: Sat, 11 Feb 2017 20:12:16 +0000
Message-ID: <22669.c279172443@nixpkgs.nixlore.dev>
In-Reply-To: <22669@nixpkgs.nixlore.dev>
References: <22669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22669#issuecomment-279172443
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env` without explicit `-A` ignores stuff that doesn't conform to license and brokennes requirements.  In particular, it's intentional that `nix-env -qa` does *not* show unfree packages by default.
