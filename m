From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Sat, 10 Sep 2016 01:10:24 +0000
Message-ID: <18454.c246078016@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-246078016
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It consistently fails for me both on the latest unstable and 16.09 channels. Can you try updating your channels?

My suspect was commit  457eddd18f180af2a2fd6285feeae7250b535281 but I wasn't able to revert it cleanly to try it out.
