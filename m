From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-completions: init at version 0.18.0
Date: Sun, 26 Jun 2016 21:49:41 +0000
Message-ID: <16512.c228625087@nixpkgs.nixlore.dev>
In-Reply-To: <16512@nixpkgs.nixlore.dev>
References: <16512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16512#issuecomment-228625087
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works for me. Thanks!

Sorry, but just found another small nitpick: The license "various" is unfortunately not very expressive. I understand why you picked it but I guess we can safely use at least `stdenv.lib.licenses.free` here as placeholder to mark it at least as "freeish". The completions that have a license seem to be MIT-style licensed which we can assume as a base for all contributions to the repo.
