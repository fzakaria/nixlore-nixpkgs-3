From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Tue, 17 Jan 2017 07:11:49 +0000
Message-ID: <9250.c273038710@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-273038710
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbaum98 It's more to do with bringing user-profile configuration inline with how NixOS configures the entire OS. Yes there's already functionality in NixOS to install user-packages based on `~/.nixpkgs/config.nix`, but there's no functionality to manage `.dotfiles`. So there's on need for a PR for the former, but there can be a PR for the latter.
