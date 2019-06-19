From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual has an insane number of dependencies
Date: Wed, 19 Jun 2019 10:27:16 +0000
Message-ID: <63513.c503502950@nixpkgs.nixlore.dev>
In-Reply-To: <63513@nixpkgs.nixlore.dev>
References: <63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-503502950
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be caused by the dependencies on `pandoc` and `nixdoc`, maybe we can get rid of those? The manual used to depend only on xsltproc IIRC.
