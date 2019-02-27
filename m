From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-7.0.1 build fails: undefined reference to `__divmoddi4'
Date: Wed, 27 Feb 2019 15:29:45 +0000
Message-ID: <56457.c467906923@nixpkgs.nixlore.dev>
In-Reply-To: <56457@nixpkgs.nixlore.dev>
References: <56457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56457#issuecomment-467906923
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using a 64-bit Linux. I don't know why it would be building a 32-bit version if it was doing so, but it's possible, so I will test your change, thanks.
