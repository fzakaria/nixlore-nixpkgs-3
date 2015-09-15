From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-15.09
Date: Tue, 15 Sep 2015 04:13:23 +0000
Message-ID: <9471.c140274918@nixpkgs.nixlore.dev>
In-Reply-To: <9471@nixpkgs.nixlore.dev>
References: <9471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9471#issuecomment-140274918
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo on 32bit linux has transient failures, sometimes it's trying to fetch a git repository. http://hydra.nixos.org/build/25136475/log/raw

cc @madjar @wizeman
