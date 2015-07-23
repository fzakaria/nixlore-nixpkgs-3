From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sic: init at 1.2
Date: Thu, 23 Jul 2015 09:11:59 +0000
Message-ID: <8963.c124029588@nixpkgs.nixlore.dev>
In-Reply-To: <8963@nixpkgs.nixlore.dev>
References: <8963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8963#issuecomment-124029588
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. You don't need a builder.sh. Remove it, you can set `makeFlags` directly in the nix derivation.

(Do we still have documentation referring to builder.sh?)
