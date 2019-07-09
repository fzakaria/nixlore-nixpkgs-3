From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django: Init at 2.0.2
Date: Tue, 09 Jul 2019 16:31:57 +0000
Message-ID: <64518.c509714496@nixpkgs.nixlore.dev>
In-Reply-To: <64518@nixpkgs.nixlore.dev>
References: <64518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64518#issuecomment-509714496
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Django-2.0 reached EOL on April 1, 2019 (c.f. https://www.djangoproject.com/download/). We still support 1.11, 2.1 and 2.2 (the 2.* being python3 only).

I close this PR and will have a look at the others later today.

And to be fair, none of the Django derivations are tested in nixpkgs since it would require stuff we do not have in isolated environments (such as databases servers). But yes, we could try to test what does not require those “impurities”. I guess the line in this PR was copied from existing derivations.
