From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mono50 doesn't include msbuild
Date: Tue, 17 Jul 2018 16:35:58 +0000
Message-ID: <29817.c405646662@nixpkgs.nixlore.dev>
In-Reply-To: <29817@nixpkgs.nixlore.dev>
References: <29817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29817#issuecomment-405646662
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was quite easy to install the MSBuild Ubuntu package into my home directory via GNU Stow. I don't know how to package a deb, and even then it's definitely not the right way to package an open-source utility. If anyone can give me any advice (either on packaging the deb or building in an FHS chroot), I'll package it, but it's not necessary for me right now.
