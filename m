From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Mon, 09 Jul 2018 17:56:08 +0000
Message-ID: <33589.c403565860@nixpkgs.nixlore.dev>
In-Reply-To: <33589@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#issuecomment-403565860
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I did think about that here. There should be no effect on native, since the `&&` will short circuit. [On cross it's unclear, with the length check per derivation, but the splicing nasty fetcher filtering removed.]
