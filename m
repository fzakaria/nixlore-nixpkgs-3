From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Added an option to set default systemd.exec config
Date: Sat, 12 Nov 2016 12:24:23 +0000
Message-ID: <20335.c260119173@nixpkgs.nixlore.dev>
In-Reply-To: <20335@nixpkgs.nixlore.dev>
References: <20335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20335#issuecomment-260119173
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case of "testing to see what breaks" is fine, and is why @edolstra mentioned it being marked as internal. However, this kind of deep mucking about in NixOS is very easy to accomplish with a local clone, no PRs required.

It is very unlikely there will be a single option a regular user will be safely able to add to every unit, without causing breakage. I think this is what he means by the option can't be used correctly.
