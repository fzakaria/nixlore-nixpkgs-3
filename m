From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv no longer builds on darwin due to PR #2798
Date: Tue, 17 Jun 2014 16:22:24 +0000
Message-ID: <2982.c46330422@nixpkgs.nixlore.dev>
In-Reply-To: <2982@nixpkgs.nixlore.dev>
References: <2982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2982#issuecomment-46330422
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I agree, but you've completely broken my Nix environment, and presumably the environment of anyone else who uses modern Mavericks (i.e., not what the Hydra machine is using).  It's proving non-trivial to fix these issues also, so I'm going to revert your change locally until I have time another day to address these.

I would like in future for Hydra to not be accepted as proof that a major change like this is acceptable.  I had told you on IRC that your stdenv branch broke my environment, but it was ignored because you saw the Hydra status.
