From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of poppler_qt4
Date: Wed, 20 Dec 2017 07:28:22 +0000
Message-ID: <32883.c352986468@nixpkgs.nixlore.dev>
In-Reply-To: <32883@nixpkgs.nixlore.dev>
References: <32883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32883#issuecomment-352986468
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It's used just in two packages, apparently (`frescobaldi` and `open-pdf-presenter`).~  Hopefully those can be soon migrated to Qt5.  Otherwise we can keep old version for `poppler_qt4` only and keep updating the rest...
