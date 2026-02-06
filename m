From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBoxOVA does not work for more than 64gb baseImageSize
Date: Fri, 06 Feb 2026 10:21:07 +0000
Message-ID: <59867.c3859441021@nixpkgs.nixlore.dev>
In-Reply-To: <59867@nixpkgs.nixlore.dev>
References: <59867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59867#issuecomment-3859441021
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a regression with 25.11. I have this problem even with sub 64 GB images, cptfs just hangs at 100% CPU pretty much regardless the image size. Is there a workaround, so I can build ova images again?
