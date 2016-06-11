From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 320 -> 325
Date: Sat, 11 Jun 2016 17:18:38 +0000
Message-ID: <16135.c225375796@nixpkgs.nixlore.dev>
In-Reply-To: <16135@nixpkgs.nixlore.dev>
References: <16135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16135#issuecomment-225375796
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda The sixel support in xterm is independent of the `libsixel`. The `libsixel` provides an encoder/decoder for images from/to sixel format. The xterm support is for graphics display.
