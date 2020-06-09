From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient does not work in Nix shells due to changed TMPDIR
Date: Tue, 09 Jun 2020 09:50:41 +0000
Message-ID: <55201.c641175281@nixpkgs.nixlore.dev>
In-Reply-To: <55201@nixpkgs.nixlore.dev>
References: <55201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55201#issuecomment-641175281
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aij Yes, I think the current behaviour is confusing. Nonetheless, I’m now using a shortcut in ranger to open Emacs in the current directory, and not `emacsclient` that often, so maybe I wouldn’t be hit by this issue so much in fact. Let’s try to unset my `TMPDIR` and see if I still have issues with my current workflow.
