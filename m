From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Sat, 04 Jan 2020 03:16:15 +0000
Message-ID: <64319.c570751932@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-570751932
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would still like to get this working. I think the steps remaining are

1) Dig through Cling/clang options and figure out how to stop it from looking at impure paths
2) Add all the necessary libs and symlink hacks to the derivation

I don't have time in the immediate future to dig into this. Maybe I'll make another push once the exciting fix mentioned in https://github.com/jupyter-xeus/xeus-cling/issues/91 is released in Cling...
