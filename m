From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses doesn't add headers under .nix-profile/include
Date: Wed, 19 Jul 2017 08:58:35 +0000
Message-ID: <27483.c316319551@nixpkgs.nixlore.dev>
In-Reply-To: <27483@nixpkgs.nixlore.dev>
References: <27483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27483#issuecomment-316319551
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ncurses` uses multiple outputs. The headers can be found in `ncurses.dev`.

What are you doing that you are installing headers in a profile? If I am correct that is not supported, and the recommended/supported workflow is to use Nix for building software.
