From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Was exercism dropped from nixpkgs?
Date: Mon, 17 Oct 2016 10:41:26 +0000
Message-ID: <19597.c254173474@nixpkgs.nixlore.dev>
In-Reply-To: <19597@nixpkgs.nixlore.dev>
References: <19597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19597#issuecomment-254173474
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it wasn't exposed to `top-level` before and that's why it was removed.
I can get it back and expose it as top level package if you want.
