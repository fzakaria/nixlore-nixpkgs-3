From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add derivation flags to enable some official patches
Date: Wed, 18 Jul 2018 01:30:07 +0000
Message-ID: <43579.c405779737@nixpkgs.nixlore.dev>
In-Reply-To: <43579@nixpkgs.nixlore.dev>
References: <43579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43579#issuecomment-405779737
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why add an overlay when you can just add an option? Personally, I like this.

The only nitpick I have is that I think that the patches should be moved up into the `let` block because I hope stdenv would eventually reject all unknown attributes.
