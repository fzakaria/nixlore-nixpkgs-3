From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: Add GnuTLS as an alternative to openSSL
Date: Sun, 14 Aug 2016 12:18:58 +0000
Message-ID: <17694.c239670682@nixpkgs.nixlore.dev>
In-Reply-To: <17694@nixpkgs.nixlore.dev>
References: <17694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17694#issuecomment-239670682
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok regarding your comment on building with libressl, it only needs overriding openssl with it so no other changes are necessary.

Otherwise this looks fine since you've addressed @edolstra's comment, is it good to go from your side?
