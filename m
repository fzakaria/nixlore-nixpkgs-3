From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsepol-2.4 does not build on OS X
Date: Thu, 17 Nov 2016 03:34:54 +0000
Message-ID: <20487.c261146225@nixpkgs.nixlore.dev>
In-Reply-To: <20487@nixpkgs.nixlore.dev>
References: <20487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20487#issuecomment-261146225
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't expect it to. It should be marked as linux-only. Emacs does depend on it by accident as of a couple of days ago, which is probably why you're noticing? @jwiegley fixed it in master earlier today though.
