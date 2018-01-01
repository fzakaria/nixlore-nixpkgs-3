From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ts3client is missing a library?
Date: Mon, 01 Jan 2018 16:16:07 +0000
Message-ID: <33274.c354661537@nixpkgs.nixlore.dev>
In-Reply-To: <33274@nixpkgs.nixlore.dev>
References: <33274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33274#issuecomment-354661537
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Studio3T/robomongo/issues/1384

If we're in the same case, looks like it could be linked to an incompatible libc? Problem is, there are no details in the error message…

@nathanielbaxter any idea? (I think you are the maintainer of this package)
