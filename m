From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Would an additional platform check GHC version for Windows Subsystem for Linux make sense?
Date: Sat, 26 Aug 2017 11:38:50 +0000
Message-ID: <28471.c325118278@nixpkgs.nixlore.dev>
In-Reply-To: <28471@nixpkgs.nixlore.dev>
References: <28471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28471#issuecomment-325118278
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be feasible to add a boolean argument to the GHC Nix expression that enables/disables use of large-address-space at compile-time so that people who want that can override the default choice easily. Disabling it for all of Linux by default doesn't sound like a good idea to me.

@NickSeagull, does this answer your question?
