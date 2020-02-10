From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "No space left on device" running out of Inodes on server
Date: Mon, 10 Feb 2020 17:56:44 +0000
Message-ID: <79109.c584250392@nixpkgs.nixlore.dev>
In-Reply-To: <79109@nixpkgs.nixlore.dev>
References: <79109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79109#issuecomment-584250392
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened to me as well recently and the error message `No space left on device` is not very helpful. Not much we can do about that I guess.

Documenting this is a good idea (not sure which section of the manual) but `nix.gc.options = "--delete-older-than 60d";` not so.
