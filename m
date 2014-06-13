From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix x11 include and lib parameters for configure script.
Date: Fri, 13 Jun 2014 06:15:07 +0000
Message-ID: <2923.c45979084@nixpkgs.nixlore.dev>
In-Reply-To: <2923@nixpkgs.nixlore.dev>
References: <2923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2923#issuecomment-45979084
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe useX11 could be made parameter expression? Different defaults on large and small platforms, but changeable from outside.
