From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to gcc 4.7
Date: Sun, 30 Dec 2012 15:03:24 +0000
Message-ID: <237.c11765279@nixpkgs.nixlore.dev>
In-Reply-To: <237@nixpkgs.nixlore.dev>
References: <237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237#issuecomment-11765279
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that gcc 4.7 has much better gdwarf4 support, which I'd like to use in my system when debugging things.

I've also been told that gcc until 4.7.2 has important issues for the mips platform. I've had some kernels built in 4.6 not booting, I think related to this. I've no solid proof though.
