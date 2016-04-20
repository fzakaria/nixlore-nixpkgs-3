From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre library is built without UTF8 support
Date: Wed, 20 Apr 2016 20:44:12 +0000
Message-ID: <14830.c212598727@nixpkgs.nixlore.dev>
In-Reply-To: <14830@nixpkgs.nixlore.dev>
References: <14830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14830#issuecomment-212598727
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I suppose we could configure the C library `pcre` with `--enable-utf` to remedy that issue. Is anyone aware of a good reason why we shouldn't do this? Does this feature have any unwanted side effects for people who don't use it? I wonder because it seems curious that `libpcre` does not enable UTF support by default.
