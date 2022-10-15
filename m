From: "wolfsprite" <wolfsprite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Sat, 15 Oct 2022 22:07:04 +0000
Message-ID: <63489.c1279840703@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-1279840703
X-GitHub-Login: wolfsprite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't even know what Baloo was until today while trying to determine what was repeatedly locking up my system. :/
Is there still no declarative Nix method of disabling Baloo so it doesn't decide to use up all my CPU?
I see that I can run `balooctl disable` but I'd like to have a line in my .nix configs.
