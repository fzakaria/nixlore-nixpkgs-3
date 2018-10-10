From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove .dir-locals.el
Date: Wed, 10 Oct 2018 19:24:37 +0000
Message-ID: <48157.c428699824@nixpkgs.nixlore.dev>
In-Reply-To: <48157@nixpkgs.nixlore.dev>
References: <48157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48157#issuecomment-428699824
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this. They were all safe local variables so it is pretty normal to have them set (Nix has done it for a while: https://github.com/NixOS/nix/blob/master/.dir-locals.el). Do you also have issues in that?

This can be configured with enable-local-variables but IIRC it defaults to t.

Was there a specific one that was tripping up? I do recall bug-reference-bug-regexp being made safe only in 26.1 it could have been a problem in Emacs 25.
