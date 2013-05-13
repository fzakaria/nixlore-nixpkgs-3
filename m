From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 12:53:24 +0000
Message-ID: <529.c17809505@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17809505
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, May 13, 2013 at 05:49:54AM -0700, Bjørn Forsman wrote:

> "find ... -type f" only matches regular files, not symlinks. But even if it didn't, it wouldn't hurt to strip an *.so first through its symlink and then again on the real file.

Well, I meant that maybe stripping a symlink, makes it not be a symilnk
anymore. No idea. :)
