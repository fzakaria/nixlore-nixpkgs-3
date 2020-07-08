From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Wed, 08 Jul 2020 00:35:58 +0000
Message-ID: <85345.c655211318@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-655211318
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it could cause unwanted dependencies on `ping6` as well as wrong assumptions and a bit of confusion

Maybe then `ping6` could be a script that just tells people to use `ping -6` instead?  I suppose that's too weird though.
