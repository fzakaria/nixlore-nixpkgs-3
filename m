From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 02 Jan 2019 19:46:45 +0000
Message-ID: <52983.c450964957@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983#issuecomment-450964957
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lnl7 @fridh It looks like there are a lot more failures with the new Darwin stdenv stuff than I expected. I have opened a PR to fix **some of them** here:

https://github.com/NixOS/nixpkgs/pull/53230

But, I wonder if it would be best to take these out of staging-next? I should probably create a Hydra jobset to handle all of them.
