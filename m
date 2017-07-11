From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generalize building of LFE
Date: Tue, 11 Jul 2017 09:46:31 +0000
Message-ID: <27295.c314392498@nixpkgs.nixlore.dev>
In-Reply-To: <27295@nixpkgs.nixlore.dev>
References: <27295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27295#issuecomment-314392498
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, perhaps noteworthy is the `Makefile` will change dramatically in 1.3, such that the manual `installPhase` will likely be obviated. Perhaps we could pass that (or a more generic/inclusive `@args`) as an optional parameter to the generic builder.
