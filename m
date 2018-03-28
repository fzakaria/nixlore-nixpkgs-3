From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of poppler_qt4
Date: Wed, 28 Mar 2018 11:05:06 +0000
Message-ID: <32883.c376848117@nixpkgs.nixlore.dev>
In-Reply-To: <32883@nixpkgs.nixlore.dev>
References: <32883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32883#issuecomment-376848117
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a [pull request](https://github.com/NixOS/nixpkgs/pull/37986) updating qpdfview, which makes open-pdf-presenter the last thing depending on `poppler_qt4` (via the python library). Since it is abandoned, it is not likely to be updated. Do we remove it?
