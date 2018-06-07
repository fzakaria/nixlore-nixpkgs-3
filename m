From: "qrilka" <qrilka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: in nix-shell, 'pipenv install' etc. fail with "ModuleNotFoundError: No module named 'pip._internal'"
Date: Thu, 07 Jun 2018 13:56:42 +0000
Message-ID: <39558.c395429328@nixpkgs.nixlore.dev>
In-Reply-To: <39558@nixpkgs.nixlore.dev>
References: <39558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39558#issuecomment-395429328
X-GitHub-Login: qrilka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://nixos.org/nixpkgs/manual/#how-to-consume-python-modules-using-pip-in-a-virtualenv-like-i-am-used-to-on-other-operating-systems - that failed with `No module named 'pip._internal'` for my until I added `export PYTHONPATH=venv/lib/python3.6/site-packages/:$PYTHONPATH`
