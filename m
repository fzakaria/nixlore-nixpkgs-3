From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.10 -> 4.10.2
Date: Fri, 12 Apr 2019 12:37:59 +0000
Message-ID: <59144.c482558686@nixpkgs.nixlore.dev>
In-Reply-To: <59144@nixpkgs.nixlore.dev>
References: <59144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59144#issuecomment-482558686
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`samba` is sucessfully building and working. Tested it on my server.

`sambaFull` fails with the message mentioned by @xeji.  Adding `lmdb` and `gpgme` to `buildInputs` makes it compile.
