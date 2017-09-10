From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phantomjs2 is broken
Date: Sun, 10 Sep 2017 16:03:34 +0000
Message-ID: <29144.c328352287@nixpkgs.nixlore.dev>
In-Reply-To: <29144@nixpkgs.nixlore.dev>
References: <29144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29144#issuecomment-328352287
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, adding the `qt5.qtbase` package's `/bin/` subdirectory to `$PATH` seems to help here.
