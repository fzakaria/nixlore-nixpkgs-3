From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual has an insane number of dependencies
Date: Mon, 03 Jul 2023 19:06:53 +0000
Message-ID: <63513.c1619021044@nixpkgs.nixlore.dev>
In-Reply-To: <63513@nixpkgs.nixlore.dev>
References: <63513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63513#issuecomment-1619021044
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be pretty well done with #239636, though we still have all of rust in the build closure (since nixdoc is written in rust, and dropping the library function docs probably isn't viable)
