From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update gitlab
Date: Thu, 24 Sep 2015 09:13:55 +0000
Message-ID: <9890.c142864299@nixpkgs.nixlore.dev>
In-Reply-To: <9890@nixpkgs.nixlore.dev>
References: <9890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9890#issuecomment-142864299
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga I could think of a way to run it using lightweight container with overlayfs mounted over read only gitlab package in nix store. We can already do this with runc/docker/lxc but I think we need some official way embeded in nix.
