From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre: No module named unrardll
Date: Fri, 01 May 2020 18:57:49 +0000
Message-ID: <86152.c622517308@nixpkgs.nixlore.dev>
In-Reply-To: <86152@nixpkgs.nixlore.dev>
References: <86152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86152#issuecomment-622517308
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds legit to me as well. Though that would make sense if https://github.com/kovidgoyal/unrardll was even packaged in NixOS ! You can try to fix it @aciceri by adding this package to `python-packages.nix` and add this as a dependency to calibre
