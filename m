From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/debug.nix overhaul
Date: Tue, 03 Apr 2018 10:58:58 +0000
Message-ID: <38368.rc178785713@nixpkgs.nixlore.dev>
In-Reply-To: <38368.patch.2cc7caca5c51@nixpkgs.nixlore.dev>
References: <38368@nixpkgs.nixlore.dev> <38368.patch.2cc7caca5c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38368#discussion_r178785713
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -117,7 +117,7 @@ let
>        traceXMLVal traceXMLValMarked traceSeq traceSeqN traceValSeq
>        traceValSeqFn traceValSeqN traceValSeqNFn traceShowVal
>        traceShowValMarked showVal traceCall traceCall2 traceCall3
> -      traceValIfNot runTests testAllTrue strict traceCallXml
> +      traceValIfNot runTests testAllTrue traceCallXml

Needs release notes.
