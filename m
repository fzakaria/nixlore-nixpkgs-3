From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce suspend hibernate gone
Date: Sat, 07 Sep 2013 19:41:50 +0000
Message-ID: <940.c24008219@nixpkgs.nixlore.dev>
In-Reply-To: <940@nixpkgs.nixlore.dev>
References: <940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24008219
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, I've reverted libusb locally, for upower only. AFAIK it doesn't pass the reference to anybody else, so should work.
https://github.com/NixOS/nixpkgs/pull/942
