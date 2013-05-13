From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 12:49:53 +0000
Message-ID: <529.c17809340@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17809340
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"find ... -type f" only matches regular files, not symlinks. But even if it didn't, it wouldn't hurt to strip an *.so first through its symlink and then again on the real file.
