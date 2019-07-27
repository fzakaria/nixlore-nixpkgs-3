From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert firmware-linux-nonfree to fix broken Ath10k/QCA9377 wlan adapters [18.09]
Date: Sat, 27 Jul 2019 19:02:25 +0000
Message-ID: <52645.c515706228@nixpkgs.nixlore.dev>
In-Reply-To: <52645@nixpkgs.nixlore.dev>
References: <52645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52645#issuecomment-515706228
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) as 18.09 is not supported (since a small while), I'm closing this PR.

Though, I didn't look to see if there was a better resolution on the now current stable, or unstable. This issue sure was problematic, and this is the main reason this wasn't merged: introduce a regression for some users, or fix a regression for some :/.

If there is anything to do on current stable or unstable, feel free to open a new PR, though I don't know if there is anything to do.

Thanks again for contributing, though, sorry for not having a resolution for this during the lifetime of 18.09.
