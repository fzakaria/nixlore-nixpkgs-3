From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Semi-automated Emacs package updates
Date: Wed, 15 Nov 2017 18:50:33 +0000
Message-ID: <31334.c344690635@nixpkgs.nixlore.dev>
In-Reply-To: <31334@nixpkgs.nixlore.dev>
References: <31334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31334#issuecomment-344690635
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried that `nix-build` expression.  It appears to have done some reasonable amount of testing, in a not-outrageous amount of time, and far fewer packages failed than I expected.  I'll look into incorporating the process into the update workflow.
