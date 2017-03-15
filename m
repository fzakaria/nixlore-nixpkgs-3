From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Wed, 15 Mar 2017 23:54:16 +0000
Message-ID: <23819.c286916449@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-286916449
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, for one, welcome our new penultimate overlords!

More seriously, nice to have freetype-ultimate cleaned up with something from upstream, we've been even dragging along 3rd party patches to make it build lately. From your overview it's not immediately obvious what is `fontconfig-penultimate` and how it differs from `fontconfig-ultimate` (is it a maintained fork or something with different goals?). Personally I feel okay about reducing configurability traded for less hacks and more valid implementation, however this needs an entry in the changelog.
