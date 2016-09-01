From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuid-wrapper activationScript is not atomic
Date: Thu, 01 Sep 2016 10:17:42 +0000
Message-ID: <18124.c244037296@nixpkgs.nixlore.dev>
In-Reply-To: <18124@nixpkgs.nixlore.dev>
References: <18124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18124#issuecomment-244037296
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Well, we can just change nixos-install not to create that tmpfs, right? Not sure why it's doing that anyway...
