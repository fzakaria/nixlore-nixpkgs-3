From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Tue, 08 Sep 2015 13:44:30 +0000
Message-ID: <287.c138563387@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138563387
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it was another manifestation of the same bug, so it should be OK now.

I'm still planning to at least make all non-binary packages fixed-output, so they will be shared regardless of changing platform, stdenv, etc. IMO, that will be useful on Hydra and maybe for some users as well.
