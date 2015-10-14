From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow deprecate / obsolete NixOS options outside of Nixpkgs/NixOS
Date: Wed, 14 Oct 2015 17:26:22 +0000
Message-ID: <10385.c148125670@nixpkgs.nixlore.dev>
In-Reply-To: <10385@nixpkgs.nixlore.dev>
References: <10385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10385#issuecomment-148125670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixos the renames throw warnings (unlike nixpkgs ATM), so what about a policy to annotate deprecated names with a date and allow removing them after some time?
