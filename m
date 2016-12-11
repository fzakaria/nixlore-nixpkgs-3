From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No output defined for shell (bash/zsh/fish) completion files
Date: Sun, 11 Dec 2016 17:18:18 +0000
Message-ID: <21053.c266294214@nixpkgs.nixlore.dev>
In-Reply-To: <21053@nixpkgs.nixlore.dev>
References: <21053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21053#issuecomment-266294214
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For that I recommend `${!outputBin}` &ndash; that's the output where binaries are to be put.
