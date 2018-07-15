From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gthumb does not play videos
Date: Sun, 15 Jul 2018 07:24:14 +0000
Message-ID: <43551.c405072814@nixpkgs.nixlore.dev>
In-Reply-To: <43551@nixpkgs.nixlore.dev>
References: <43551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43551#issuecomment-405072814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably does not have one of the codecs you want. Perhaps you need `gst-plugins-good` or `bad`.
