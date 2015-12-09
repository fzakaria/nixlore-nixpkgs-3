From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Wed, 09 Dec 2015 21:15:13 +0000
Message-ID: <8186.c163393802@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-163393802
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie Can you show me how your derivation looks like, so that I can try to reproduce?

I'm wondering if you simply forgot to point your derivation to your new project... otherwise it would be weird that you saw the error "`Cargo.lock` is missing" if the file is really there...
