From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtags: link to libclang.dylib at absolute path on darwin
Date: Wed, 17 May 2017 21:13:57 +0000
Message-ID: <25309.c302233461@nixpkgs.nixlore.dev>
In-Reply-To: <25309@nixpkgs.nixlore.dev>
References: <25309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25309#issuecomment-302233461
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 This is dragging out a bit. If there isn't much of a hue and cry around nixpkgs due to the `libclang` name, the benefits of the right fix (i.e. what you've done) may not be a whole lot more than fixing `rtags`. Can we apply this spot fix now and hope that the timeout situation gets resolved at some point in the future allowing you to more confidently push the right fix?
