From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: error nixops deploy
Date: Sat, 15 Feb 2020 06:57:42 +0000
Message-ID: <79849.c586561680@nixpkgs.nixlore.dev>
In-Reply-To: <79849@nixpkgs.nixlore.dev>
References: <79849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79849#issuecomment-586561680
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you try combining libs built against different glibc versions, I believe such problems can happen.  (I can't see why that should be the case in the first post, though.)
