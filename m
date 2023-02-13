From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing unfree with nix-env -i <package> -f <somefile> does not display the unfree warning
Date: Mon, 13 Feb 2023 15:23:08 +0000
Message-ID: <22669.c1428131547@nixpkgs.nixlore.dev>
In-Reply-To: <22669@nixpkgs.nixlore.dev>
References: <22669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22669#issuecomment-1428131547
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this has changed, but generally people should use `-A` where this doesn't happen. (There are also many other reasons to use `-A`: speed, avoiding ambiguity, ...)
