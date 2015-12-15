From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak: fix leveldb hash
Date: Tue, 15 Dec 2015 12:52:16 +0000
Message-ID: <11731.c164755236@nixpkgs.nixlore.dev>
In-Reply-To: <11731@nixpkgs.nixlore.dev>
References: <11731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11731#issuecomment-164755236
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I updated the code to `fetchFromGitHub`, but it also involved some updates to the `postUnpackPhase` as `fetchFromGitHub` keeps the unpacked archive unlike `fetchurl`.

The derivation is building fine, but probably a riak user should test it and check it work as expected before merging.
