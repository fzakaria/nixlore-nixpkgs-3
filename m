From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use openssl 1.1 by default
Date: Sat, 17 Feb 2018 13:06:25 +0000
Message-ID: <22357.c366440344@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357#issuecomment-366440344
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best summary I've found about Erlang and OpenSSL 1.1 is here:
https://www.bountysource.com/issues/48736281-erlang-doesn-t-build-correctly-for-certain-versions-of-openssl-1-1-x

TL;DR: Erlang <R20 does not and probably will not support OpenSSL 1.1. So either we drop older Erlangs or we pin them to previous OpenSSL version.
