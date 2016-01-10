From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl is broken on staging
Date: Sun, 10 Jan 2016 15:05:39 +0000
Message-ID: <12279.c170358276@nixpkgs.nixlore.dev>
In-Reply-To: <12279@nixpkgs.nixlore.dev>
References: <12279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12279#issuecomment-170358276
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat pretty much the entire change to the `cyrus-sasl` broke it for me, not just the LFS patch. I had to take out `autoreconfHook` before the problem went away. I can't push right now but can make the change later.
