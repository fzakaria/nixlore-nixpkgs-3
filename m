From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot fails when xorg-server build script tries to open directories under /var/tmp
Date: Sat, 03 Dec 2016 10:13:28 +0000
Message-ID: <19673.c264630297@nixpkgs.nixlore.dev>
In-Reply-To: <19673@nixpkgs.nixlore.dev>
References: <19673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19673#issuecomment-264630297
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to go around this error is to remove everything in /var/tmp.
