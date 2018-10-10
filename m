From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpgme: enable python3 support
Date: Wed, 10 Oct 2018 04:32:02 +0000
Message-ID: <46304.c428434452@nixpkgs.nixlore.dev>
In-Reply-To: <46304@nixpkgs.nixlore.dev>
References: <46304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46304#issuecomment-428434452
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! I actually did largely the same thing to get gpgme working w/py3 for use with recent `alot`:

https://github.com/dtzWill/nixpkgs/commit/70c4b8fff75e9d9c5c7e0a042af91742bcf37cfa

(commit not intended for upstream inclusion as-is, but even so it's what I've been using and works for me--yours looks the same but better ;))
