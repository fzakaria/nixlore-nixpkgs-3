From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Solving #30396
Date: Tue, 27 Feb 2018 21:49:10 +0000
Message-ID: <35896.c369038416@nixpkgs.nixlore.dev>
In-Reply-To: <35896@nixpkgs.nixlore.dev>
References: <35896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35896#issuecomment-369038416
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this desktop file as it is belongs to the NiXOS emacs service, as you have proposed.

My suggestion is to merge your PR now.

Later on the `emacseditor` script (which just starts `emacsclient`) and the corresponding desktop file can be moved to the emacs package, where it can be useful to more people.
