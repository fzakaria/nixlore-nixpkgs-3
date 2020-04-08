From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Wed, 08 Apr 2020 12:23:32 +0000
Message-ID: <84633.c610927139@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-610927139
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue 2 was introduced in https://github.com/NixOS/nixpkgs/pull/72056   to fix https://github.com/NixOS/nixpkgs/issues/48845

However it seems like a bit of a workaround to me that seems to be more of a bug in `switch-to-configuration.pl` which doesn't restart `oneshots` properly so maybe the cure was worse than the harm and we should try fixing it another way.
