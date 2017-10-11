From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumBeta fails to build on 17.09
Date: Wed, 11 Oct 2017 22:54:43 +0000
Message-ID: <30322.c335971795@nixpkgs.nixlore.dev>
In-Reply-To: <30322@nixpkgs.nixlore.dev>
References: <30322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30322#issuecomment-335971795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, repeatedly catching a compiler crash halfway through, again.  Probably OK, just that Ryzen bug again, and it's certainly a better state than before.  Pushed as 80550eacc45.
