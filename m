From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin Mojave: request to backport #59278
Date: Mon, 15 Apr 2019 17:40:20 +0000
Message-ID: <59341.c483348994@nixpkgs.nixlore.dev>
In-Reply-To: <59341@nixpkgs.nixlore.dev>
References: <59341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59341#issuecomment-483348994
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been backporting darwin compatibility fixes to both the current and previous release where possible since the first nixpkgs-*-darwin channel was introduced. As far as I can tell both 18.09 and 18.03 work fine on macOS 10.14, only 17.09 and older where not updated.

From the description I have a suspicion that you are not using the latest version of 18.03, but a very old commit from before the fixes where applied.
