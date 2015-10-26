From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: refactor, add randomEncryption option
Date: Mon, 26 Oct 2015 11:04:46 +0000
Message-ID: <10464.c151101092@nixpkgs.nixlore.dev>
In-Reply-To: <10464@nixpkgs.nixlore.dev>
References: <10464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10464#issuecomment-151101092
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running this on machines without swap, with unencrypted (using hibernation) and encrypted one with no issues. Also after some reading [1](https://gitlab.com/cryptsetup/cryptsetup/wikis/FrequentlyAskedQuestions#5-security-aspects) it looks a fixed passphrase should indeed be enough. I plan to merge this in several days if there would be no issues.
