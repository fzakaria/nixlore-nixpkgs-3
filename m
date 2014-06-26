From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux CVE-2014-0206
Date: Thu, 26 Jun 2014 11:13:53 +0000
Message-ID: <3090.c47213648@nixpkgs.nixlore.dev>
In-Reply-To: <3090@nixpkgs.nixlore.dev>
References: <3090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3090#issuecomment-47213648
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `linuxPackages_testing.kernel` doesn't build on release (it does on master), but it's probably not worth debugging. The rest builds fine.
