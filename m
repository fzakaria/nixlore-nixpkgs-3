From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Sat, 11 Mar 2017 04:04:37 +0000
Message-ID: <23562.c285840183@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-285840183
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, I just updated and it does build the projects now... although I now get an error about plugins and OpenGL when I launch it. That doesn't pertain to this issue, however.

As far as composing development environments in qtcreator, I think that my idea to set environment variables based on package names has potential; I'm going to try it out and see how it goes. Either way, it appears that the issue I opened has been resolved. Thanks!
