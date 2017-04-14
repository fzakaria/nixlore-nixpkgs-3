From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilers should be supported better/more available
Date: Fri, 14 Apr 2017 21:01:06 +0000
Message-ID: <24899.c294235888@nixpkgs.nixlore.dev>
In-Reply-To: <24899@nixpkgs.nixlore.dev>
References: <24899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24899#issuecomment-294235888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the toolchain is the first thing you need for each cross-platform.  When you have that, you just "evaluate all packages with it", though most packages won't compile without changing their expressions.  I think all I've written applies to compilers as well.
