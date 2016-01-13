From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nix-env -i emacs" installs "emacs-2048-game-20151026.1433"
Date: Wed, 13 Jan 2016 20:07:44 +0000
Message-ID: <12353.c171417816@nixpkgs.nixlore.dev>
In-Reply-To: <12353@nixpkgs.nixlore.dev>
References: <12353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12353#issuecomment-171417816
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The downside of (1) is that it makes packages undiscoverable. Regardless of whether to do (1), (2) is still a good idea, since we really shouldn't have name conflicts or package names that start with digits.
