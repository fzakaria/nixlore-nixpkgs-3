From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move extensions to separate output
Date: Mon, 31 Dec 2018 09:35:04 +0000
Message-ID: <32817.c450625168@nixpkgs.nixlore.dev>
In-Reply-To: <32817@nixpkgs.nixlore.dev>
References: <32817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32817#issuecomment-450625168
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose non-FHS outputs have a standard prefix so as not to clutter the resulting attribute set. Would it work to prefix them with `output`, considering we also use `outputBin` and such in the implementation of multiple outputs.
