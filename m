From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nm-applet crash when connecting to l2tp vpn
Date: Fri, 06 Jul 2018 16:56:23 +0000
Message-ID: <42167.c403090263@nixpkgs.nixlore.dev>
In-Reply-To: <42167@nixpkgs.nixlore.dev>
References: <42167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42167#issuecomment-403090263
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds similar to what I was encountering previously (and most recently this morning),
which I found was fixed by bumping networkmanagerapplet: #43123 .

Does that fix the problem for you?
