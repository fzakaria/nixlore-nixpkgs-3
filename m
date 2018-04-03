From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: generate updateMicrocode
Date: Tue, 03 Apr 2018 12:10:58 +0000
Message-ID: <33018.c378227894@nixpkgs.nixlore.dev>
In-Reply-To: <33018@nixpkgs.nixlore.dev>
References: <33018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33018#issuecomment-378227894
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko   Strongly disagree here as its an equivalent of setting nixpkgs.config.allowUnfree = true;  thus will taint every installation by default, which is a reverse policy of the current nixos from optin to optout.

That said, being complete new user, I have myself figured and found these options myself. My system booted without them likewise fine. In general, AMD patches CPUs with AGEISA BIOS updates, so does Intel - however these updates are optional and up to the user.

This is should be mentioned on a) Installation page   b) NIxos wiki - not be made default option, because this action is in conflict with policy.
