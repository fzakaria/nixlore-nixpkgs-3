From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Wed, 04 Oct 2017 19:57:51 +0000
Message-ID: <30085.c334271499@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-334271499
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Thanks a lot! It's compiling now.

It seems odd that they would say that the problem is "old obsolete fonts which are rare nowadays", because the problem happens with ***all*** fonts, including new fonts.

It seems to me that the real problem is a lack of good support for non-anti-aliasing, it has nothing to do with "obsolete fonts".

This is further proven by the fact that the older versions of freetype work great without anti-aliasing, so why can't they just use the old algorithm when anti-aliasing is turned off?
