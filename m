From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypari2: init at 1.1.4
Date: Sun, 15 Apr 2018 09:45:38 +0000
Message-ID: <38782.c381393515@nixpkgs.nixlore.dev>
In-Reply-To: <38782@nixpkgs.nixlore.dev>
References: <38782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38782#issuecomment-381393515
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does upstream know?

From the README:

> Any other way to install cypari2 is not supported. In particular, python setup.py install will produce an error.

> I've removed the installPhase and the package seems to build fine.

Yes it builds, but it does not generate that one file, which is supposed to be generated and dependet upon by `sagelib`.
