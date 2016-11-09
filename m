From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Wed, 09 Nov 2016 12:56:18 +0000
Message-ID: <20270.c259408424@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-259408424
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libm` is provided by _glibc_, not gcc5. I see no reason why it should be necessary to add the compiler to the `buildInputs`. In fact, chances are that this addition interferes with the build rather than fix it. (I'm speculating, though; I haven't actually tested it. I don't use `buildStackProject` myself.)
