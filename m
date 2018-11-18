From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: remove unused build inputs, drop wrapper
Date: Sun, 18 Nov 2018 13:56:24 +0000
Message-ID: <47724.c439694690@nixpkgs.nixlore.dev>
In-Reply-To: <47724@nixpkgs.nixlore.dev>
References: <47724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47724#issuecomment-439694690
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm kind of late for the party, but just realized that the `dmenu`-wrapper was removed. I added this one in #37492 because the `st`'s man page says:
> Launch dmenu to enter a unicode codepoint and send the corresponding glyph to st.

This should be reverted imho.
