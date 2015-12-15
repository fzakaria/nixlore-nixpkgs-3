From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox fails to start
Date: Tue, 15 Dec 2015 13:05:42 +0000
Message-ID: <11728.c164757530@nixpkgs.nixlore.dev>
In-Reply-To: <11728@nixpkgs.nixlore.dev>
References: <11728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11728#issuecomment-164757530
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas thanks, I can confirm `LD_LIBRARY_PATH=/home/phunehehe/.nix-profile/lib dropbox` works! Am I supposed to add this `LD_LIBRARY_PATH=/home/phunehehe/.nix-profile/lib` thing to my shell profile though?
