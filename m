From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Thu, 09 Apr 2020 15:16:59 +0000
Message-ID: <80379.c611584980@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-611584980
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the compiler not even building we're quite safe from such bugs ;-) 

After that point is addressed, on 20.03 I see the default ghc is 8.6.5 (doesn't differ by platform AFAIK).  Master has 8.8.3 now.  Perhaps we can conservatively backport the default upgrade only on some platforms, but I don't know...  (to be clear, I don't know much about Haskell)
