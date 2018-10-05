From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos system-activation: support activation scripts run in a user context
Date: Fri, 05 Oct 2018 02:29:26 +0000
Message-ID: <47842.c427227715@nixpkgs.nixlore.dev>
In-Reply-To: <47842@nixpkgs.nixlore.dev>
References: <47842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47842#issuecomment-427227715
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is good to go despite the lack of tests? We really should have some (although I think the encryptfs test isn't relevant in this case) but it's of course your call if it's more important to ship 18.09 assuming this is the last pending blocker.
