From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The LLVM man pages change is miserable
Date: Thu, 22 Jun 2017 06:14:56 +0000
Message-ID: <26756.c310285949@nixpkgs.nixlore.dev>
In-Reply-To: <26756@nixpkgs.nixlore.dev>
References: <26756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26756#issuecomment-310285949
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would technically not be an output of the same derivation, but it is possible to add such attributes (though `passthru` to avoid the dependency).
