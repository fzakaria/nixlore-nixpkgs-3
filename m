From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails to reload user service files due to bug in switch-to-configuration.pl
Date: Sun, 02 Sep 2018 12:33:19 +0000
Message-ID: <45897.c417927676@nixpkgs.nixlore.dev>
In-Reply-To: <45897@nixpkgs.nixlore.dev>
References: <45897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45897#issuecomment-417927676
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While #45945 does fix my problem, I also think its probably better to tell su to explicitly use bash. Fish is not the only potential login shell around, and the set of possible login shells may change in the future (adding shells with totally different syntax).
