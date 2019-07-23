From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Working Emoji Config for Desktop Users?
Date: Tue, 23 Jul 2019 10:06:56 +0000
Message-ID: <65279.c514145126@nixpkgs.nixlore.dev>
In-Reply-To: <65279@nixpkgs.nixlore.dev>
References: <65279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65279#issuecomment-514145126
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue is more general than NixOS specifically. utf-8 multi-byte support is generally quite bad in terminals and other places.

Maybe start with a reproducible example and then make a list of apps that support utf-8 multi-byte properly.

The other dimension is what type of font to install to support all the fancy emoji code-points.
