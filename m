From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Sun, 21 Jul 2019 13:31:36 +0000
Message-ID: <64985.c513554929@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-513554929
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently your scanner does not use imagescan v2 (aka epkowa) but imagescan v3 (aka utsushi). I packaged "blindly" utsushi in https://github.com/NixOS/nixpkgs/pull/65223. Can you test it?
