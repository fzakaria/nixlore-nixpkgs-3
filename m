From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils and gcc manpages hidden by wrappers
Date: Wed, 05 Sep 2018 18:07:00 +0000
Message-ID: <43547.c418826571@nixpkgs.nixlore.dev>
In-Reply-To: <43547@nixpkgs.nixlore.dev>
References: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-418826571
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In c981787db951afb11c1328461df82d4277ebec07 and fa412972091538376d1d4ffd446803b5d9385cbb, to be precise.

@edolstra, what exactly was not to your liking there? Reverting bugfixes without explanation isn't nice.

Do you want `binutils-wrapper` to put docs into `propagated-user-env-packages` like `cc-wrapper` did (and does again after these reverts) or what? If yes, then why? I think symlinking is a cleaner solution, as, I think, wrappers should just reexport outputs of their inputs when possible.

If Nixpkgs was SLNOS and SLNOS had centralized committer list like Nixpkgs I'd seriously think about removing you from that list after this and 4d1332e507fe55103bc5ddd0a384447dc7833e12.

Did either of those break anything?
