From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: fix VPN plugin service definition targets
Date: Thu, 13 Sep 2018 01:47:32 +0000
Message-ID: <46201.c420855442@nixpkgs.nixlore.dev>
In-Reply-To: <46201@nixpkgs.nixlore.dev>
References: <46201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46201#issuecomment-420855442
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to make the thing that builds the symlinks for `environment.etc` fail hard if it's asked to build links into derivations that don't exist?
