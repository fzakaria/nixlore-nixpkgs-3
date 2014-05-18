From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: icu4c installs correctly, but is broken on Darwin (can't find data files)
Date: Sun, 18 May 2014 19:35:02 +0000
Message-ID: <2687.c43449148@nixpkgs.nixlore.dev>
In-Reply-To: <2687@nixpkgs.nixlore.dev>
References: <2687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2687#issuecomment-43449148
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `U_ZERO_ERROR` is harmless, so this is just broken on Darwin then.
