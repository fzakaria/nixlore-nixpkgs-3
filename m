From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: support for OS X
Date: Mon, 26 May 2014 19:41:34 +0000
Message-ID: <2636.c44213643@nixpkgs.nixlore.dev>
In-Reply-To: <2636@nixpkgs.nixlore.dev>
References: <2636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2636#issuecomment-44213643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `platforms` is the wrong thing to do. It's supposed to be always present and contain a list of all platforms that theoretically make sense for the package (i.e. supported upstream).
