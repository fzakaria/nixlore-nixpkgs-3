From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substituteInPlace: no warning when "--replace" doesn't match
Date: Mon, 16 Jan 2017 18:06:17 +0000
Message-ID: <21195.c272928942@nixpkgs.nixlore.dev>
In-Reply-To: <21195@nixpkgs.nixlore.dev>
References: <21195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21195#issuecomment-272928942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would be nice to make this an error, but we would have to change the implementation significantly, as bash's pattern substitution feature does not support such a thing (manual page doesn't mention it).
