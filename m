From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks from 10.9 to 10.10
Date: Wed, 15 Mar 2017 03:00:21 +0000
Message-ID: <23907.c286627100@nixpkgs.nixlore.dev>
In-Reply-To: <23907@nixpkgs.nixlore.dev>
References: <23907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23907#issuecomment-286627100
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be able to help with emacs25Macport! It can be pretty finicky with macOS headers so we have to set some c flags:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/emacs/macport-25.1.nix#L62

It might help if you remove those two flags and see if that fixes anything.
