From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs fixes
Date: Tue, 14 Nov 2017 01:47:55 +0000
Message-ID: <31579.c344119140@nixpkgs.nixlore.dev>
In-Reply-To: <31579@nixpkgs.nixlore.dev>
References: <31579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31579#issuecomment-344119140
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we somehow get this into a blocking test? (recurseIntoAttrs maybe?)

That seems to be a good idea, but I was not able to make nix-env recurse into emacs packages using recurseIntoAttrs.
