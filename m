From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.X11XCB no longer builds. Holds back nixos-unstable.
Date: Sat, 28 May 2016 15:45:43 +0000
Message-ID: <15771.c222314934@nixpkgs.nixlore.dev>
In-Reply-To: <15771@nixpkgs.nixlore.dev>
References: <15771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15771#issuecomment-222314934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, this isn't the only problem blocking the unstable\* channels from security update &ndash; container tests are also broken and there I have no clue about cause or solution. (EDIT: well I do suspect systemd update might be the commit causing it.)
