From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sat, 23 May 2020 21:10:07 +0000
Message-ID: <72964.c633140906@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-633140906
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important to provide a way to fully disable style checks _and style warnings_ for test scripts, at least for use outside of Nixpkgs.  We use NixOS tests at work and it's not important for those scripts to conform to the style rules of NixOS's tests.  The warnings during evaluation are just noise.

Could we possibly support `skipLint = "silent"` or something please?  _(Edit: If checking of the test scripts is kept at all, of course!)_
