From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [texlive] Adding Gregorio
Date: Mon, 13 Jun 2016 20:01:47 +0000
Message-ID: <16215.c225691426@nixpkgs.nixlore.dev>
In-Reply-To: <16215@nixpkgs.nixlore.dev>
References: <16215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16215#issuecomment-225691426
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `gregoriotex-4.1.4` in the latest texlive upstream, so this is just one piece of the bigger problem: our texlive state is around a year old, and quite a few users mind that.

IIRC there is at least one PR trying to (partially) resolve that. Lately I haven't been motivated to invest much time into _TeX_ and others with merge privileges don't seem to step in a lot, so the state is lagging a bit. I see texlive-2016 was released ~~about a week ago~~, so within a couple weeks I might get to updating to that version.
