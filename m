From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove PATH assumption from fhs-userenv.
Date: Tue, 15 Dec 2015 13:51:42 +0000
Message-ID: <11710.c164770537@nixpkgs.nixlore.dev>
In-Reply-To: <11710@nixpkgs.nixlore.dev>
References: <11710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11710#issuecomment-164770537
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This part of `build-fhs-chrootenv` is common -- it builds an actual FHS environment. Anyway, let's merge this, assumptions like that are invalid anyway (what if we'd change the default shell in FHS in future?).
