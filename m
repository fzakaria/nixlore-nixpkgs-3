From: "Xaltonon" <Xaltonon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang++ works in nix-shell, but doesn't when installed into the user profile
Date: Mon, 13 Aug 2018 00:31:20 +0000
Message-ID: <44860.c412382624@nixpkgs.nixlore.dev>
In-Reply-To: <44860@nixpkgs.nixlore.dev>
References: <44860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44860#issuecomment-412382624
X-GitHub-Login: Xaltonon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I found this in the first place is all the tooling based off of clang that I need in my user profile also broke. (clang-tidy, irony-server, etc)
