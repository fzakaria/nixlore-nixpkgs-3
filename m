From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Installation Failure on "Bash on Ubuntu on Windows"
Date: Mon, 22 Aug 2016 21:15:57 +0000
Message-ID: <17915.c241553147@nixpkgs.nixlore.dev>
In-Reply-To: <17915@nixpkgs.nixlore.dev>
References: <17915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17915#issuecomment-241553147
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chexxor: apparently he meant `readelf -a /bin/ls`, but I think the above readelf output looks OK as unchanged binaries are supposed to run under Windows this way IIRC.
