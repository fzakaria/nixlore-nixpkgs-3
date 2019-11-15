From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p4merge.bin: error while loading shared libraries: libssl.so.1.0.0: cannot open shared object file: No such file or directory
Date: Fri, 15 Nov 2019 17:05:55 +0000
Message-ID: <73456.c554444501@nixpkgs.nixlore.dev>
In-Reply-To: <73456@nixpkgs.nixlore.dev>
References: <73456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73456#issuecomment-554444501
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by backporting #71301
