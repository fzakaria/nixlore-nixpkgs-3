From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Wed, 10 Jan 2018 01:17:28 +0000
Message-ID: <33589.c356467879@nixpkgs.nixlore.dev>
In-Reply-To: <33589@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#issuecomment-356467879
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose while we decide whether or not to reflex the restriction, we can still clean up the deps that unequivocally need it https://github.com/NixOS/nixpkgs/pull/33681 .
