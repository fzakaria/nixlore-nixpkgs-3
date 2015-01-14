From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Wed, 14 Jan 2015 20:19:58 +0000
Message-ID: <5655.c69984134@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-69984134
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's just the two lines of 3e1fdb7. CC @shlevy. Sure, we can work around it just in distutils, but I think it will be safer to have that nixpkgs-wide.
