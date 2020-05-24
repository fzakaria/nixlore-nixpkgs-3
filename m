From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package displaycal broken in 20.03
Date: Sun, 24 May 2020 17:07:57 +0000
Message-ID: <88226.c633261278@nixpkgs.nixlore.dev>
In-Reply-To: <88226@nixpkgs.nixlore.dev>
References: <88226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88226#issuecomment-633261278
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says `Warning: ImportError: No module named dbus`, i guess you have to add `dbus-python` to the `propagatedBuildInputs`, like you have done with `numpy`.
