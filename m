From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xapianBindings compilation error on master
Date: Sat, 19 Mar 2016 10:51:06 +0000
Message-ID: <13899.c198682090@nixpkgs.nixlore.dev>
In-Reply-To: <13899@nixpkgs.nixlore.dev>
References: <13899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13899#issuecomment-198682090
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just made an attempt to fix this problem. However I don't really understand why the configure script fails. `zend.h` is clearly in `${php}/include/php/Zend` for me.
