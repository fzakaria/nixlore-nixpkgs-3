From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx service doesn't start on reboot
Date: Tue, 20 Jan 2015 08:48:45 +0000
Message-ID: <5832.c70621748@nixpkgs.nixlore.dev>
In-Reply-To: <5832@nixpkgs.nixlore.dev>
References: <5832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5832#issuecomment-70621748
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I know, using 0.0.0.0 works fine.
But as nixos does not know about this, we cannot cleverly depend on either network.target or network-online.target. Of course adding options to all services to choose whether to wait for an ip is an option.
