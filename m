From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should "emacsWrapper" also wrap PATH and PYTHONPATH?
Date: Tue, 24 Oct 2017 09:02:47 +0000
Message-ID: <30705.c338923818@nixpkgs.nixlore.dev>
In-Reply-To: <30705@nixpkgs.nixlore.dev>
References: <30705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30705#issuecomment-338923818
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with that approach is that we would potentially need to wrap everything in existence.

I use a combination of emacs, direnv and emacs-direnv to set up things up on a project level. Works OK so far.
