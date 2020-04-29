From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change the order of locale archive search path
Date: Wed, 29 Apr 2020 21:31:32 +0000
Message-ID: <85823.c621475902@nixpkgs.nixlore.dev>
In-Reply-To: <85823@nixpkgs.nixlore.dev>
References: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823#issuecomment-621475902
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a matter of fact, I am not even sure what is the purpose of having current item 3 in the patch at all, as during build it will be in `LOCALE_ARCHIVE` anyway, and during runtime it is far less likely to exist that the system one, but even if it does, it is not very useful as people don’t normally use `C.UTF-8` as their locale.
