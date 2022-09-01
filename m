From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Thu, 01 Sep 2022 20:34:48 +0000
Message-ID: <54707.c1234752188@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1234752188
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See man tmpfs for the meaning of size.

https://www.man7.org/linux/man-pages/man5/tmpfs.5.html
