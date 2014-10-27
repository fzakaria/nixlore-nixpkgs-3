From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Mon, 27 Oct 2014 10:44:00 +0000
Message-ID: <4666.c60574931@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60574931
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build logs are not meant to be read by regular users. Moreover, users typically use channel binaries, in which case they won't even have the logs.

I do remember some discussion about such user-messages, but somehow such things don't seem to fit into the nix ecosystem.
