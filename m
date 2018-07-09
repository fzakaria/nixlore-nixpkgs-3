From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [wip] Remove binary blobs
Date: Mon, 09 Jul 2018 18:47:27 +0000
Message-ID: <43263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43263
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This removes some packages that are hopefully completely unnecessary now that a source-based alternative exists for them.

Here are the names effected:

- firefox-bin
- thunderbird-bin
- tensorflow (now uses tensorflow/src.nix)

To make the transition from these easier, I think it would be good to provide some alternatives. I have added a nur-packages repo that contains the old expressions: https://github.com/matthewbauer/nur-packages

There could be a good reason for keeping these around but my understanding is that we can now use the official branding in the source-based firefox & thunderbird.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43263
base-commit: d3a63b2b788aa2c9f5436953e7678032949240f2
