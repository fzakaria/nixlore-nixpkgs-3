From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change default date of nix store to increase compatibility?
Date: Tue, 30 Apr 2019 10:47:15 +0000
Message-ID: <60446.c487906674@nixpkgs.nixlore.dev>
In-Reply-To: <60446@nixpkgs.nixlore.dev>
References: <60446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60446#issuecomment-487906674
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just switching from one arbitrary date to another.  When doing this, I'd anticipate that some "new modern framework" will come that will assume that anything before 2010 can be ignored.  The shift might help in practice, though... but I suspect nixpkgs/stdenv won't be enough and we'd need to shift _nix store_ dates as well, i.e. break its compatibility.
