From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: rewrite derivation
Date: Sun, 18 Feb 2018 09:52:44 +0000
Message-ID: <35080.c366504334@nixpkgs.nixlore.dev>
In-Reply-To: <35080@nixpkgs.nixlore.dev>
References: <35080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35080#issuecomment-366504334
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My original motivation for this complexity was to split Avidemux over several derivations so that one can build GTK and Qt plugins separately from core libraries. However given that there is only one backend now which people would likely use (Qt 5) it doesn't seem to worth it now. Thanks!

P.S.: I'm okay with keeping me as a maintainer.
