From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Mon, 27 Nov 2017 09:02:56 +0000
Message-ID: <29396.c347118191@nixpkgs.nixlore.dev>
In-Reply-To: <29396@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#issuecomment-347118191
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If not, I'll just give up on `--enable-targets=all` in binutils

I think multitarget binutils (enabled in https://github.com/NixOS/nixpkgs/pull/30484/commits/f8741c38cd546e3ff18ce9d708de14ff2aae68ab) is a good thing even if they can not be used for cross.

EDIT: For example, they enable you to disassemble arm binaries on x86.
