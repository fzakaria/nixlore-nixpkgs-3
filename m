From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-modules/generated: regen for formatting, luv -> 1.28
Date: Tue, 21 May 2019 13:09:06 +0000
Message-ID: <61561.c494383726@nixpkgs.nixlore.dev>
In-Reply-To: <61561@nixpkgs.nixlore.dev>
References: <61561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61561#issuecomment-494383726
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah the README mentions WITH_SHARED_LIBUV. Have you tried via  cmakeFlags = [ -D WITH_SHARED_LIBUV ]  ? (is there a specific error for "   # This is a hacky way to specify -DWITH_SHARED_LIBUV=ON which # should be possible but I'm unable to make work." or it just doens't work xD ? )
