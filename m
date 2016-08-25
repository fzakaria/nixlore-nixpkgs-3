From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Thu, 25 Aug 2016 18:35:56 +0000
Message-ID: <17902.c242494572@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242494572
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what works for me:
https://github.com/knedlsepp/nixpkgs/tree/fix-python3.5-jupyter-1.0.0
However, I don't know how to fix `dbus` properly. Why the `ImportError: No module named 'gi'` does not exist on Linux is unclear to me. There is also nothing special on homebrew: https://github.com/Homebrew/homebrew-python/blob/master/python-dbus.rb
