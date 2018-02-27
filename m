From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdas: 0.4.4 -> 0.4.5
Date: Tue, 27 Feb 2018 16:03:04 +0000
Message-ID: <35876.c368928942@nixpkgs.nixlore.dev>
In-Reply-To: <35876@nixpkgs.nixlore.dev>
References: <35876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35876#issuecomment-368928942
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool! Thanks for reviewing. You can delete `result`, and since nix-build doesn't add a gc root; you can use the nix garbage collector to clear out what got downloaded, if you need more space on your machine.
