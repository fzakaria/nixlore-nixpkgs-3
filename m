From: "marol75" <marol75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnustep (unar)
Date: Sat, 26 Dec 2026 09:04:51 +0000
Message-ID: <607207.c8089301277@nixpkgs.nixlore.dev>
In-Reply-To: <607207@nixpkgs.nixlore.dev>
References: <607207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607207#issuecomment-8089301277
X-GitHub-Login: marol75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! :)
Should I create a separate folder and this file? Or I can add this part in my configuration.nix?

I tried
 `nix run 'nixpkgs#nixpkgs-review' pr 607236`
and got 
`Has to be executed from nixpkgs repository`

It seems I have to wait until it will be merged into unstable or... maybe update of gnustep to 1.32.0 version.
