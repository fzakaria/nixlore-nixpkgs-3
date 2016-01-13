From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clean up abandoned branches of nixpkgs
Date: Wed, 13 Jan 2016 09:17:00 +0000
Message-ID: <12288.c171224625@nixpkgs.nixlore.dev>
In-Reply-To: <12288@nixpkgs.nixlore.dev>
References: <12288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12288#issuecomment-171224625
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `syscall-tracing` branch was used to write https://nixos.org/~eelco/pubs/tracing-ase2014.pdf. I don't think that code was ever intended to be merged into mainline `master`, but I might be wrong. Anyway, I'd rather leave that branch alone and let Eelco decide what to do about it since there's published material based on that code.
