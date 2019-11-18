From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dante: client not built with preloading support.
Date: Mon, 18 Nov 2019 17:08:44 +0000
Message-ID: <73697.c555113200@nixpkgs.nixlore.dev>
In-Reply-To: <73697@nixpkgs.nixlore.dev>
References: <73697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73697#issuecomment-555113200
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Shados, I've dug through the source a little bit, and it seems that the configure scripts are setting preloading support to false. Unfortunately I do not really understand the autoconf tooling or the preload mechanism, so I'm having a hard time debugging, do you have any tips?
