From: "krakjn" <krakjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage does not remove systemd-boot entries
Date: Mon, 02 Sep 2024 18:28:36 +0000
Message-ID: <51834.c2325184227@nixpkgs.nixlore.dev>
In-Reply-To: <51834@nixpkgs.nixlore.dev>
References: <51834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51834#issuecomment-2325184227
X-GitHub-Login: krakjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @fourdragons 
The `-p` switch is what tripped me up as well. Thanks for posting the fix!
