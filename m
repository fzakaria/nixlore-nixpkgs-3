From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: Don't add host-suffix to fixed-output derivations names
Date: Mon, 08 Jan 2018 07:14:32 +0000
Message-ID: <33589.c355896186@nixpkgs.nixlore.dev>
In-Reply-To: <33589@nixpkgs.nixlore.dev>
References: <33589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33589#issuecomment-355896186
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh also with this change, we can remove hacks in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/splice.nix#L34-L40 and knock off that todo.

Sorry the conversation wasn't the clearest thing to follow, but thanks for tackling this!
