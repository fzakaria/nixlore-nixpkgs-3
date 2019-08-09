From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/prosody: update prosody tests
Date: Fri, 09 Aug 2019 12:35:45 +0000
Message-ID: <63150.c519901841@nixpkgs.nixlore.dev>
In-Reply-To: <63150@nixpkgs.nixlore.dev>
References: <63150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63150#issuecomment-519901841
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse: Sure! In general this looks fine, although I cannot really speak to the prosody part of it. The one thing which should be fixed before merging is that the ejabberd wasn't actually moved, but copied. So if I'm not mistaken, we would end up with two ejabberd test.

@teto: Fine by me.
