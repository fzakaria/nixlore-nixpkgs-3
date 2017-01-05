From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 4.3 -> 4.4
Date: Thu, 05 Jan 2017 00:13:46 +0000
Message-ID: <18676.c270525338@nixpkgs.nixlore.dev>
In-Reply-To: <18676@nixpkgs.nixlore.dev>
References: <18676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18676#issuecomment-270525338
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see any particular reason.  I was perhaps cautious with the version that was relatively little-tested at that time.

Let's try it now f803270b7e00, as we're doing multiple mass-rebuilds anyway.  Some distros use 4.4 already, and dozens of packages experience no build problems with it.
