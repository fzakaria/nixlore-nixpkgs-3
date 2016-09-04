From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exec -a broken on coreutils
Date: Sun, 04 Sep 2016 17:00:38 +0000
Message-ID: <17267.c244614623@nixpkgs.nixlore.dev>
In-Reply-To: <17267@nixpkgs.nixlore.dev>
References: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267#issuecomment-244614623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> changing coreutils is a mass-rebuild type of change

I meant you can use the overridden coreutils _only_ for the packages where needed, without affecting stdenv or anything else.
