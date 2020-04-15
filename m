From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Wed, 15 Apr 2020 21:05:44 +0000
Message-ID: <84633.c614279764@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-614279764
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we should revert https://github.com/NixOS/nixpkgs/pull/72056   now that I come to think of it doesn't it actually completely break renewal? not only activation?!   as the `timer` will never be able to re-fire the unit

Edit: Reverting PRs:
 - https://github.com/NixOS/nixpkgs/pull/85332
 - https://github.com/NixOS/nixpkgs/pull/85333
