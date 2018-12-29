From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyarrow build failures on darwin: PermissionError when test suite opens sockets
Date: Sat, 29 Dec 2018 18:18:21 +0000
Message-ID: <53044.c450510672@nixpkgs.nixlore.dev>
In-Reply-To: <53044@nixpkgs.nixlore.dev>
References: <53044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53044#issuecomment-450510672
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on a similar setup (macOS 10.13.6). Any idea why it can't bind a socket?
