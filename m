From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix idris & llvm-general builds
Date: Mon, 16 Jun 2014 13:18:43 +0000
Message-ID: <2941.c46176492@nixpkgs.nixlore.dev>
In-Reply-To: <2941@nixpkgs.nixlore.dev>
References: <2941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2941#issuecomment-46176492
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that building the haddock documentation works fine -- what doesn't work is building the hyperlinked version of the source code. So instead of setting `noHaddock = true`, it's probably better to set `hyperlinkSource = false`.
