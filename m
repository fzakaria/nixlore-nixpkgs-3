From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding gtk2hs-buildtools through overrides is not complete
Date: Thu, 04 Jun 2020 00:50:13 +0000
Message-ID: <48891.c638535003@nixpkgs.nixlore.dev>
In-Reply-To: <48891@nixpkgs.nixlore.dev>
References: <48891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48891#issuecomment-638535003
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important, the experience is really bad any time these "special" packages need to be overridden and in my experience, introduces many strange build errors if not done exactly right, including tweaking some GHC-related variables in build phases.
