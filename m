From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add missing libs and clean up
Date: Fri, 23 Jan 2015 12:21:49 +0000
Message-ID: <5907.c71186192@nixpkgs.nixlore.dev>
In-Reply-To: <5907@nixpkgs.nixlore.dev>
References: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907#issuecomment-71186192
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange...this built twice for me with no problems on NixOS (x86_64, chroot builds enabled).

I've only seen this type of error with Racket sporadically on Hydra and Travis.  Usually, subsequent builds completed without error, but it has been bothersome.  I've just never been able to reproduce it locally.

Could `enableParallelBuilding` be affecting this?
