From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: add native notifications support
Date: Sat, 24 Feb 2018 19:20:43 +0000
Message-ID: <35478.c368252545@nixpkgs.nixlore.dev>
In-Reply-To: <35478@nixpkgs.nixlore.dev>
References: <35478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35478#issuecomment-368252545
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using `LD_LIBRARY_PATH` can't we patch source code to include full paths to the libraries? Usually that's straightforward -- `grep` by the library name and use `substituteInPlace`.
