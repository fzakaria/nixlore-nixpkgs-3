From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve handling of rubbish in ghcWithPackages
Date: Wed, 11 Oct 2017 22:54:37 +0000
Message-ID: <30304.c335971775@nixpkgs.nixlore.dev>
In-Reply-To: <30304@nixpkgs.nixlore.dev>
References: <30304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30304#issuecomment-335971775
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's a good point. I suppose we could throw an error if any non-Haskell packages are included in the package list.
