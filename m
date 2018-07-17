From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refuse to install pkgs without specified license when allowUnfree = false
Date: Tue, 17 Jul 2018 22:32:11 +0000
Message-ID: <43231.c405749640@nixpkgs.nixlore.dev>
In-Reply-To: <43231@nixpkgs.nixlore.dev>
References: <43231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43231#issuecomment-405749640
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem like a good idea, there are lot's of meta packages in nixpkgs like buildEnv which don't have (and probably shouldn't have) license information. Anything unfree in nixpkgs that doesn't have a license specified is a problem and should be fixed.
