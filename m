From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: bump version and limit platforms
Date: Tue, 22 May 2018 00:32:50 +0000
Message-ID: <40902.c390826036@nixpkgs.nixlore.dev>
In-Reply-To: <40902@nixpkgs.nixlore.dev>
References: <40902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40902#issuecomment-390826036
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is fine (here's the [formula that](https://github.com/Homebrew/homebrew-core/blob/master/Formula/wireguard-go.rb) I wrote for Homebrew). The next version will also support FreeBSD, if Nix runs on that.
