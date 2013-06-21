From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinality breaks some fonts in Firefox
Date: Fri, 21 Jun 2013 21:00:05 +0000
Message-ID: <663.c19840434@nixpkgs.nixlore.dev>
In-Reply-To: <663@nixpkgs.nixlore.dev>
References: <663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/663#issuecomment-19840434
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is a sad issue. Webkit browsers seem fine, I haven't seen any other regression while using Firefox all the time. On this page also Opera has problems (all recent master). My tip was that it could be caused by the way of combining system and non-system libraries (cairo, pango, freetype, pixman), but enabling system cairo doesn't seem to change anything.

Infinality is a configurable option of freetype already.

I'm not sure what to do ATM. We could disable infinality by default and update freetype in one step.
