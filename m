From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensmtpd: 5.4.5p1 -> 5.7.1p1
Date: Fri, 02 Oct 2015 11:04:21 +0000
Message-ID: <9955.c144991398@nixpkgs.nixlore.dev>
In-Reply-To: <9955@nixpkgs.nixlore.dev>
References: <9955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9955#issuecomment-144991398
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on NixOS, and it works with or without chroot enabled.  I have now added the path to libevent to the configure flags, as the was the library which was used from `/usr/lib`.  I hope that this was the only impure reference.
