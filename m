From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: update to version 7.31.0
Date: Fri, 28 Jun 2013 04:44:23 +0000
Message-ID: <678.c20170218@nixpkgs.nixlore.dev>
In-Reply-To: <678@nixpkgs.nixlore.dev>
References: <678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/678#issuecomment-20170218
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was concerned about the security of the bootstrapping process.  I just remembered the curl command-line tool isn't affected by the vulnerability, so it doesn't matter.

It seems like updating one of these bootstrap binaries across all platforms would be a headache though :-(

(I'm having trouble building stdenv-updates; looking into that before I can test this patch.)
