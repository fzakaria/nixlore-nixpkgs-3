From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to start kde
Date: Sat, 24 Mar 2018 18:49:03 +0000
Message-ID: <37720.c375915907@nixpkgs.nixlore.dev>
In-Reply-To: <37720@nixpkgs.nixlore.dev>
References: <37720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37720#issuecomment-375915907
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My (superficial) experience is that Qt stuff is sometimes quite sensitive to mixing versions (various plugins searched on "global paths", and not graciously handling mismatches).  Unfortunately I don't have an advice here, except that generally it seems that problematic Qt packages tend to better be only installed via `systemPackages` (your case might be a bit different, though).
