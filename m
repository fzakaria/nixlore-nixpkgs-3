From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.1.3-1 goroutine abort on main start
Date: Thu, 25 Apr 2019 08:49:59 +0000
Message-ID: <60079.c486578267@nixpkgs.nixlore.dev>
In-Reply-To: <60079@nixpkgs.nixlore.dev>
References: <60079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60079#issuecomment-486578267
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can not reproduce the error.
Since it seems to work when you download it "straight from their website", I guess that there are some sort of conflicts within the nix environment.
Did you use a previous version of `protonmail-bridge` before 1.1.3-1 without any issues?
