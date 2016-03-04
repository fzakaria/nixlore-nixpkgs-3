From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackagesNg: remove old, overlapping emacs package declarations
Date: Fri, 04 Mar 2016 16:09:26 +0000
Message-ID: <13376.c192337172@nixpkgs.nixlore.dev>
In-Reply-To: <13376@nixpkgs.nixlore.dev>
References: <13376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13376#issuecomment-192337172
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Always_ is a strong word in the face of package authors that never seem to get tired of hacking elisp ;)
But yeah, I get that we need to override incompatible packages from (m)elpa, thus my reordering is probably not a wise thing to do in general. To me it was a good step up from directly managing `.emacs.d/elpa`. Despite reordering, the newScope should lead to consistent deps anyway, no?

So, does removing everything hand-rolled, that's also in `elpa` or `melpa-stable` and then only introducing overrides for incompatibility or stuff that we want to pin from `melpa`, sound like a better plan to you?
