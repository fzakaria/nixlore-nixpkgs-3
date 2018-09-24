From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we get rid of qt4?
Date: Mon, 24 Sep 2018 11:04:21 +0000
Message-ID: <46719.c423939464@nixpkgs.nixlore.dev>
In-Reply-To: <46719@nixpkgs.nixlore.dev>
References: <46719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46719#issuecomment-423939464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Migrating individual packages using qt4 is the main point IMHO.  There was discussion about this around https://github.com/NixOS/nixpkgs/issues/33248#issuecomment-406859670

And the other part is removing darwin from qt4.meta.platforms &ndash; on the point where it's not really usable on Darwin anymore (I can't see from the description when that happens).
