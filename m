From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The bluedevil shows no adapters when using KDE5 on 15.09 branch
Date: Wed, 24 Feb 2016 22:38:00 +0000
Message-ID: <13417.c188491849@nixpkgs.nixlore.dev>
In-Reply-To: <13417@nixpkgs.nixlore.dev>
References: <13417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13417#issuecomment-188491849
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We fixed this in unstable about a few weeks ago @abbradar made the final changes needed to switch to bluez5 by default unless you use kde4 and I have working bluetooth here in kde5.
Please look to the next release for this as an added feature.
https://github.com/NixOS/nixpkgs/commit/ddfb660f7bb2dfc203f9d25be381211271f33238
