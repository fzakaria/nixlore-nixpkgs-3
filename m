From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vim plugin vimproc, and add patch for ghc-mod vim plugin
Date: Sun, 12 Oct 2014 12:02:27 +0000
Message-ID: <4490.c58793658@nixpkgs.nixlore.dev>
In-Reply-To: <4490@nixpkgs.nixlore.dev>
References: <4490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4490#issuecomment-58793658
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why Travis is failing, but the problem seems to be with YouCompleteMe. However, YouCompleteMe compiles just fine here on my local machine.
I only added an attribute to the YouCompleteMe derivation that was missing, but is present in all other derivations of vim plugins. So I think it should be OK.
