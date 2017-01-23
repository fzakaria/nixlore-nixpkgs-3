From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages
Date: Mon, 23 Jan 2017 21:00:01 +0000
Message-ID: <11501.c274615155@nixpkgs.nixlore.dev>
In-Reply-To: <11501@nixpkgs.nixlore.dev>
References: <11501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11501#issuecomment-274615155
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: `man3` pages are deleted by default; see `$outputDevDoc` in [the manual](http://nixos.org/nixpkgs/manual/#multiple-output-file-type-groups).  Adding a `"devdoc"` output gets the stuff moved there automatically (or `"devman"`, as I read now).
