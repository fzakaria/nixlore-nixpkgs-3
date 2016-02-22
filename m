From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Obsolete pages on wiki
Date: Mon, 22 Feb 2016 10:32:50 +0000
Message-ID: <13180.c187115306@nixpkgs.nixlore.dev>
In-Reply-To: <13180@nixpkgs.nixlore.dev>
References: <13180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13180#issuecomment-187115306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There's no (useful) content in _sandbox_.
- _subpixel rendering_: it is enabled by default for quite a long time. We have `fonts.fontconfig.subpixel.*` options. The only still valid part of the content is that the technology might be patented, but I'm not sure if we should document that. Maybe a section listing patent risks... but personally I'm comfortable with EU not allowing SW patents.
