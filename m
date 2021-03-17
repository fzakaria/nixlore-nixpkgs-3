From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribusUnstable: PDF import fails
Date: Wed, 17 Mar 2021 18:50:50 +0000
Message-ID: <71154.c801327949@nixpkgs.nixlore.dev>
In-Reply-To: <71154@nixpkgs.nixlore.dev>
References: <71154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71154#issuecomment-801327949
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you launch Scribus from the command line and see whether any errors pop up there?

This might be https://bugs.ghostscript.com/show_bug.cgi?id=703706.
