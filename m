From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make it possible to override python3 pip
Date: Tue, 14 Jul 2015 18:47:10 +0000
Message-ID: <8813.c121338430@nixpkgs.nixlore.dev>
In-Reply-To: <8813@nixpkgs.nixlore.dev>
References: <8813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8813#issuecomment-121338430
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like /nix/store/1kfab8hs8d94f9n0xcscn6pzyqkwc9g1-python3-3.4.3/lib/python3.4/site-packages is waaay before my overriden pip in sys.path. With pip bundled with Python, shouldn't the Python's site-packages be moved to the end of sys.path?
I still have to look at where is the PYTHONPATH set
