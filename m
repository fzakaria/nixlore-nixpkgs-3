From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Sat, 29 Aug 2015 06:05:52 +0000
Message-ID: <9044.c135945799@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-135945799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, apparently. There was a discussion recently on the commit. It looks like we traded darwin for cygwin, but I believe darwin's find is what should get fixed (updated).
