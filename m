From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: install vim syntax highlighting files
Date: Mon, 09 Apr 2018 02:59:13 +0000
Message-ID: <38260.c379614711@nixpkgs.nixlore.dev>
In-Reply-To: <38260@nixpkgs.nixlore.dev>
References: <38260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38260#issuecomment-379614711
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherrypicking 13e74a838db27825c88be99b1a21fbee33aa6803 and it works for me. Obviously won't fix the build failure but it doesn't break anything either. Most likely it will need a Haskell override.
