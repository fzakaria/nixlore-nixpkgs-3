From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Additional binary caches for unusual flags
Date: Mon, 13 Jun 2016 08:49:28 +0000
Message-ID: <16190.c225522740@nixpkgs.nixlore.dev>
In-Reply-To: <16190@nixpkgs.nixlore.dev>
References: <16190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16190#issuecomment-225522740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's nixpkgs policy to minimize the number of such combinations, at least wrt. what is encouraged and built on Hydra. Most distributions do that as well, and IMO there are good reasons for that.

There are still likely to be some particular combinations that are worth adding, but I don't think it would be cases like foo-with-ffmpeg3 and foo-with-ffmpeg2.
