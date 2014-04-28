From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let users install fonts to their HOME directory
Date: Mon, 28 Apr 2014 18:01:47 +0000
Message-ID: <2437.c41591712@nixpkgs.nixlore.dev>
In-Reply-To: <2437@nixpkgs.nixlore.dev>
References: <2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2437#issuecomment-41591712
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm sure, because now `fc-cache -v` doesn't scan `~/.fonts` and `fc-list` doesn't list fonts places there.
I'm not sure how it could possibly work. Strangely enough Firefox sees fonts without those directives, while Gimp doesn't. Not sure about other software.
