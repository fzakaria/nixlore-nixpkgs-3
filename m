From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrdtool: darwin compatibility
Date: Thu, 19 May 2016 15:44:27 +0000
Message-ID: <15396.c220365774@nixpkgs.nixlore.dev>
In-Reply-To: <15396@nixpkgs.nixlore.dev>
References: <15396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15396#issuecomment-220365774
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've made this a darwin-only change. Since `tcl-8_5` [builds successfully on hydra](http://hydra.nixos.org/build/35818452), this is probably `rrdtool`'s build system using a mixture of a system `tcl` and the `tcl-8_5` package.
