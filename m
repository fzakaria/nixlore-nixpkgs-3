From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate AsciiDoc to TeXLive, mark Tetex as broken
Date: Tue, 10 Jan 2017 05:10:20 +0000
Message-ID: <21770.c271488115@nixpkgs.nixlore.dev>
In-Reply-To: <21770@nixpkgs.nixlore.dev>
References: <21770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21770#issuecomment-271488115
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We no longer build it on Hydra since 179218252, but I can still see it on master.

Still, is there a reason to have the old tetex?  I haven't heard of anyone wanting it recently, except by mistake.
