From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build i686 mesa with llvm 3.4
Date: Tue, 22 Sep 2015 06:11:07 +0000
Message-ID: <9983.c142188319@nixpkgs.nixlore.dev>
In-Reply-To: <9983@nixpkgs.nixlore.dev>
References: <9983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9983#issuecomment-142188319
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested with 3.5, and got the same result as with 3.6. It looks like I'm not the only one who has seen this on 3.5: https://llvm.org/bugs/show_bug.cgi?id=21641

I'll try using llvm 3.7 and bumping mesa to 10.6.8 or even 11 (but I'm not sure what might break with that)
