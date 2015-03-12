From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive's updmap fails with "can't locate TeXLive/TMUtils.pm" in @INC
Date: Thu, 12 Mar 2015 20:27:50 +0000
Message-ID: <6764.c78602101@nixpkgs.nixlore.dev>
In-Reply-To: <6764@nixpkgs.nixlore.dev>
References: <6764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6764#issuecomment-78602101
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path `/nix/store/qxxh0dlc6rzrvi380fhq73rpjsd45v0b-TeXLive-linkdir/tlpkg` doesn't exist, but I found `TeXLive/TLUtils.pm` in `texlive-core-2014/tlpkg` directory.
