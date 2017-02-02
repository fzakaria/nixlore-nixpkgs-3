From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tweak-tool: trick autoconf into using python2
Date: Thu, 02 Feb 2017 13:40:09 +0000
Message-ID: <22370.c276959448@nixpkgs.nixlore.dev>
In-Reply-To: <22370@nixpkgs.nixlore.dev>
References: <22370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22370#issuecomment-276959448
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something like `PYTHON = ${python.interpreter}` should also work
