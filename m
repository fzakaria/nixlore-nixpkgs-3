From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sun, 14 Jun 2020 21:54:01 +0000
Message-ID: <82920.c643827228@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-643827228
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp I don't have the motivation to work on this any more, at least not anytime soon. Apologies to everyone. Feel free to reuse expressions from this PR.

IIRC the main thing that is missing is LetsEncrypt support for Prosody<->{jicofo,videobridge} certificates.

[Here](https://github.com/mmilata/nixpkgs/blob/f3478736c0b4880903e4e333d446e842a5ad8151/nixos/tests/jitsi-meet.nix)'s OCR-enabled test of video functionality that doesn't work reliably.
