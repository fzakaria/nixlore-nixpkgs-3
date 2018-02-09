From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Fri, 09 Feb 2018 17:00:23 +0000
Message-ID: <34663.c364493279@nixpkgs.nixlore.dev>
In-Reply-To: <34663@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#issuecomment-364493279
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra : I first use it because i found it in another package and it is the nearest feature i was looking for, since i'm coming from gentoo. On that, i can make my package depend on specific use flag, and use flag globally. I use squashfuse on some kind of application bundle, and if i add an useless compression in my squashfuse libraries, it takes more space and dependencies to embed in the bundle. So i don't want "import all possible libraries". Btw, i've some more stuff to do on squashfuse, i imagine they release a new version after that.
