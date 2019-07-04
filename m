From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Thu, 04 Jul 2019 19:41:21 +0000
Message-ID: <64313.c508564060@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508564060
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe @andir added these lines, according to the blame. I've never seen that case, and I don't remember using that particular heuristic to do this, but maybe he has.

According to the Cargo documentation, it seems wrong (i.e. you're right to want to delete these two lines): https://doc.rust-lang.org/1.31.0/cargo/reference/manifest.html#the-project-layout
