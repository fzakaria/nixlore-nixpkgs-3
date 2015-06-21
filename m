From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 1.6.0 -> 1.6.2
Date: Sun, 21 Jun 2015 13:56:53 +0000
Message-ID: <8406.c113903868@nixpkgs.nixlore.dev>
In-Reply-To: <8406@nixpkgs.nixlore.dev>
References: <8406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8406#issuecomment-113903868
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failure is not caused by my change, it's a problem in lxc (same as in #8151). It builds fine on my NixOS machine but fails on other systems like debian in the travis build.  I'll try to provide a fix for lxc next week.
