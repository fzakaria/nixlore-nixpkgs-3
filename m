From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Wed, 30 Sep 2015 07:34:16 +0000
Message-ID: <10026.c144313840@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-144313840
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the generic URL doesn't work anymore but http://ftp.math.utah.edu still does (pushed commits to use that). I'm afraid they might be taking action as a result of nixpkgs causing lots of downloads from them, which might end up in this sole source being cut away in future.

I believe I still have the full archive on some computer if that happens (in nix store, after I was generating the hashes after unpacking).
