From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AArch64 for 18.03
Date: Wed, 07 Mar 2018 16:13:24 +0000
Message-ID: <33745.c371190907@nixpkgs.nixlore.dev>
In-Reply-To: <33745@nixpkgs.nixlore.dev>
References: <33745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33745#issuecomment-371190907
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that sounds like a promising work-around.  Even if it would mean to reduce the number of parallel evaluations a little.  It might actually save some work, due to the waste.  (Even trunk-combined gets a nontrivial fraction killed due to this.)
