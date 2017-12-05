From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV or GnomeMPV not play video files
Date: Tue, 05 Dec 2017 03:24:56 +0000
Message-ID: <32272.c349183601@nixpkgs.nixlore.dev>
In-Reply-To: <32272@nixpkgs.nixlore.dev>
References: <32272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32272#issuecomment-349183601
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like  you ran into this unsolved problem:  #31189.

A workaround is described [here](https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-134051412), involving creating `/run/opengl-driver/` and making some symlinks to your system opengl drivers.
