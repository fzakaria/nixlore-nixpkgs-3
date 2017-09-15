From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1 dependencies couldn't be built when nixos-rebuild
Date: Fri, 15 Sep 2017 19:37:22 +0000
Message-ID: <28099.c329879673@nixpkgs.nixlore.dev>
In-Reply-To: <28099@nixpkgs.nixlore.dev>
References: <28099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28099#issuecomment-329879673
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 27.x is available from Adobe. That's already on nixpkgs, but not on stable. The following change is needed on stable: https://github.com/NixOS/nixpkgs/commit/c2e7d1f1f2a34e075ef259195aafc63533deef5a#diff-02ca561ec60104e8acc92b78a66304ac

EDIT: Sorry, I was still on 17.03, not 17.09. Everything seems fine on 17.09.
