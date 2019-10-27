From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutls-kdh-1.0.drv doesn't build
Date: Sun, 27 Oct 2019 22:04:58 +0000
Message-ID: <72123.c546739442@nixpkgs.nixlore.dev>
In-Reply-To: <72123@nixpkgs.nixlore.dev>
References: <72123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72123#issuecomment-546739442
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the only package that needs `gnutls-kdh` is `tlspool`. Do you need `tlspool` or `gnutls-kdh` specifically in your configuration?
