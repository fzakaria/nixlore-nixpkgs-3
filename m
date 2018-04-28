From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwanted channels_root folder in .nix-defexpr
Date: Sat, 28 Apr 2018 13:44:27 +0000
Message-ID: <39651.c385176978@nixpkgs.nixlore.dev>
In-Reply-To: <39651@nixpkgs.nixlore.dev>
References: <39651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39651#issuecomment-385176978
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I figured it out. Running `sudo nix-channel --remove nixos` worked.
