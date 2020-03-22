From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: change default keyType to ec256
Date: Sun, 22 Mar 2020 11:43:04 +0000
Message-ID: <83121.c602186363@nixpkgs.nixlore.dev>
In-Reply-To: <83121@nixpkgs.nixlore.dev>
References: <83121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83121#issuecomment-602186363
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am surprised we express a default here, instead of allowing lego to pick a default on its own. I see lego also picks ec384:

https://github.com/go-acme/lego/blob/59ea57daf66d8201bd9690e227fa397732eab7f6/cmd/flags.go#L43-L47

I wonder if we should take this issue upstream to lego?
