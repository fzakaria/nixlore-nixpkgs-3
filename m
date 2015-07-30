From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: find -perm /mode doesn't work on Darwin
Date: Thu, 30 Jul 2015 08:35:22 +0000
Message-ID: <9044.c126225392@nixpkgs.nixlore.dev>
In-Reply-To: <9044@nixpkgs.nixlore.dev>
References: <9044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9044#issuecomment-126225392
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man pages confirm it being deprecated on all platforms, thanks! Staged.

@domenkozar: there was a stdenv rebuild scheduled in staging and now there's another one &ndash; would you make Hydra not rebuild all twice?
