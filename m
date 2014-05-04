From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell's glib library does not build on Darwin
Date: Sun, 04 May 2014 11:29:50 +0000
Message-ID: <2486.c42130741@nixpkgs.nixlore.dev>
In-Reply-To: <2486@nixpkgs.nixlore.dev>
References: <2486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2486#issuecomment-42130741
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `iconv_close` defined by POSIX.1-2001? Why would the GNU library not provide that symbol? That seems odd.
