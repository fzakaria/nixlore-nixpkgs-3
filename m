From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 7.x
Date: Thu, 16 Nov 2017 14:33:39 +0000
Message-ID: <27794.c344940230@nixpkgs.nixlore.dev>
In-Reply-To: <27794@nixpkgs.nixlore.dev>
References: <27794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27794#issuecomment-344940230
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I except participation will be pretty low without proper visibility on what actually is broken, i.e. we need a similar generated list of failures like we do for ZHFs: https://github.com/NixOS/nixpkgs/issues/29221.

I don't think the built-in script in nixpkgs is capable of doing a diff between evaluations but I can take my ugly parse-HTML-with-grep-and-xmllint scripts one and produce one, provided that someone arranges two evaluations from both trunk/staging and gcc-7 where the base commit is the same.
