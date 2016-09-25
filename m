From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: darwin bootstrap fixes
Date: Sun, 25 Sep 2016 16:30:37 +0000
Message-ID: <18930.c249431348@nixpkgs.nixlore.dev>
In-Reply-To: <18930@nixpkgs.nixlore.dev>
References: <18930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18930#issuecomment-249431348
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Yes, as the commit message says, the issue is with the binaries the build process downloads.

@joachifm I encountered missing headers in a sandboxed build before adding the `dev` input. I can try it again some time, or if anyone else can try it without the `dev` input I'd take their word for it.
