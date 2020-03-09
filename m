From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Mon, 09 Mar 2020 22:46:07 +0000
Message-ID: <82183.c596814937@nixpkgs.nixlore.dev>
In-Reply-To: <82183@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#issuecomment-596814937
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try to launch the desktop file included in this package it fails because it can't find an executable named "pysol". This package only provides an executable named "pysol.py", so I can only assume that you have some other version of pysolfc also installed on your system that has the tkinter dependency correctly configured. What output does `which pysol` give on your computer?
