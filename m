From: "mschristiansen" <mschristiansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] Mongo tools
Date: Wed, 13 May 2015 21:01:44 +0000
Message-ID: <7836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7836
X-GitHub-Login: mschristiansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version of MongoDB does not include the Mongo Tools, since they have been rewritten in Go and packaged separately. It is almost impossible to develop using MongoDB without the Mongo Tools.

This is my first contribution to nixpkgs and I also don't write Go for which reason it would be nice with a review of the contributed code.

I also spend some time trying to rename the different tools in the build, but without success. Currently the output name of each tool defaults to main and they overwrite each other.

@lethalman I hope you don't mind reviewing the go packages contributed and help rename the generated binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7836
base-commit: be03eefc9c55b723310d7b2970b8f62ca70344a1
