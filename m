From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix prefetch git fixes
Date: Fri, 18 Mar 2016 20:23:20 +0000
Message-ID: <14030.c198527837@nixpkgs.nixlore.dev>
In-Reply-To: <14030@nixpkgs.nixlore.dev>
References: <14030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14030#issuecomment-198527837
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second commit sounds good to me. I would be fine in landing this change right now, without any shellcheck additional modifications.

I think shellcheck might be interesting if we decide to use it globally, and if we automate this process as part of our releases of nixpkgs.  Can you open another issue for spell check?
