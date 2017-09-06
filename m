From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.6.6 -> 1.6.7
Date: Wed, 06 Sep 2017 08:35:20 +0000
Message-ID: <29008.c327415065@nixpkgs.nixlore.dev>
In-Reply-To: <29008@nixpkgs.nixlore.dev>
References: <29008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29008#issuecomment-327415065
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The project bundles all it's dependencies (including libusb) so that is not the issue. I ran dtrace on the error and got this https://gist.github.com/adisbladis/2327dce7963e0092437267fcdee51f6b
