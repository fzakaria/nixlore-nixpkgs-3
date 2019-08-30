From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests/systemd.nix is broken
Date: Fri, 30 Aug 2019 20:31:10 +0000
Message-ID: <67555.c526739630@nixpkgs.nixlore.dev>
In-Reply-To: <67555@nixpkgs.nixlore.dev>
References: <67555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67555#issuecomment-526739630
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli: Hm, I guess you can't bisect, because this looks more like a race condition and a flaky test, currently working on it, sorry for the delay.
