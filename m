From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing texlive.combined.scheme-full fails
Date: Tue, 22 Sep 2015 20:28:31 +0000
Message-ID: <10005.c142410401@nixpkgs.nixlore.dev>
In-Reply-To: <10005@nixpkgs.nixlore.dev>
References: <10005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10005#issuecomment-142410401
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is known, #9757. You can use the old `texLiveFull` in the meantime, if you really want all the ~6500 packages.
