From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools-old: init at 0.1.19
Date: Fri, 02 Feb 2018 20:36:50 +0000
Message-ID: <34530.c362699883@nixpkgs.nixlore.dev>
In-Reply-To: <34530@nixpkgs.nixlore.dev>
References: <34530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34530#issuecomment-362699883
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then it doesn't make much sense, you're right.
You might however want to rename the attribute to `samtools_0_1_19` as this is more common in Nixpkgs and put the derivation in the same folder as samtools.

To learn more about `overrideAttrs`, look [here](https://nixos.org/nixpkgs/manual/#sec-overrides).
