From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Sun, 03 May 2020 13:31:39 +0000
Message-ID: <9682.c623110845@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-623110845
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such tools can be useful, but note that if a package is broken in nixpkgs... we typically don't want to leave it that way.  Moreover, if there's good motivation, we do keep multiple versions in nixpkgs (say, llvm has many).

_EDIT: flakes were linked above already :-/_
