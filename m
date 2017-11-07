From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Latest llvm-general now requires llvm 3.5
Date: Tue, 07 Nov 2017 15:53:49 +0000
Message-ID: <10375.c342527136@nixpkgs.nixlore.dev>
In-Reply-To: <10375@nixpkgs.nixlore.dev>
References: <10375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10375#issuecomment-342527136
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, glibc-2.26 broke llvm-3.5 and I'd like not having to fix it :-)  I see upstream has branches for support of 3.8 and 3.9, but I can't see how much they're preferred w.r.t. their master (the whole project seems inactive).  Any ideas?
