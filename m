From: "sv244" <sv244@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn time changed their package format / download source
Date: Tue, 14 Jul 2015 18:33:04 +0000
Message-ID: <8800.c121334049@nixpkgs.nixlore.dev>
In-Reply-To: <8800@nixpkgs.nixlore.dev>
References: <8800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8800#issuecomment-121334049
X-GitHub-Login: sv244
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: If your binary for nw.js is not one of version 0.12.1, then the application will not work properly. If the binary does not contain the right codecs, then playback of videos will fail.

And a fast search tells me that that NixOS uses nw.js 9 or 11.
