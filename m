From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] cairocffi: 0.7.2 -> 0.8.0
Date: Mon, 13 Feb 2017 02:28:43 +0000
Message-ID: <22693.c279280097@nixpkgs.nixlore.dev>
In-Reply-To: <22693@nixpkgs.nixlore.dev>
References: <22693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22693#issuecomment-279280097
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ffi fails on mac because it tries to load `libcairo.so.2` (hard coded) while on mac the library is named `libcairo.2.dynlib`.
