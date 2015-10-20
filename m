From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow to install nix under custom NIX_STORE_DIR
Date: Tue, 20 Oct 2015 15:15:31 +0000
Message-ID: <10472.c149597807@nixpkgs.nixlore.dev>
In-Reply-To: <10472@nixpkgs.nixlore.dev>
References: <10472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10472#issuecomment-149597807
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that it isn't just RPATH. Loads of binaries (need to) hardcode paths to all kinds of stuff.
