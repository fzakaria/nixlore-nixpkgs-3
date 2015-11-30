From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox/thunderbird: no applications are offered to open downloaded files
Date: Mon, 30 Nov 2015 09:48:09 +0000
Message-ID: <11355.c160577469@nixpkgs.nixlore.dev>
In-Reply-To: <11355@nixpkgs.nixlore.dev>
References: <11355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11355#issuecomment-160577469
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it seems like Mozilla's apps don't follow XDG specs (or not exactly), as we do install `*.desktop` files, and other apps do know how to find these, e.g. thunar shows a good `open with` suggestion list when I click a PDF file.
