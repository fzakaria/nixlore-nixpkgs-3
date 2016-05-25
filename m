From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpipeline fails to build on OSX
Date: Wed, 25 May 2016 13:45:22 +0000
Message-ID: <15694.c221580601@nixpkgs.nixlore.dev>
In-Reply-To: <15694@nixpkgs.nixlore.dev>
References: <15694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15694#issuecomment-221580601
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some reference here: http://stackoverflow.com/questions/36824434/libpipeline-fails-to-compile-on-mac-os-x

The steps with the modified CFLAGS and creating windows.h with the described contents actually works but obviously `windows.h` should not be included in the first place so something is weird.
