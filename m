From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chirp: No module named gtk
Date: Thu, 28 Nov 2019 15:05:06 +0000
Message-ID: <74079.c559526905@nixpkgs.nixlore.dev>
In-Reply-To: <74079@nixpkgs.nixlore.dev>
References: <74079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74079#issuecomment-559526905
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, I believe this issue here is with its runtime.


It sounds like https://github.com/NixOS/nixpkgs/issues/56943, or maybe it's not wrapped correctly.
