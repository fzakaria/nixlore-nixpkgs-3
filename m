From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Awesome: fix issue with awesome-client, add expression for 3.5
Date: Wed, 20 Nov 2013 01:05:42 +0000
Message-ID: <1212.c28855227@nixpkgs.nixlore.dev>
In-Reply-To: <1212@nixpkgs.nixlore.dev>
References: <1212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1212#issuecomment-28855227
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from viric's message of 2013-11-19 09:18:46 +0000:

> I think the best is to have a 3.4 file, and default.nix with 3.5.
> Additionaly, I'd leave only the awesome nixos module. People can set awesome 3.4
> via packageOverrides easily.

Okay, I've made it so that 3.5 is the default and that users will need
to override to use 3.4.
