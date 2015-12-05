From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Sat, 05 Dec 2015 02:21:11 +0000
Message-ID: <6662.c162132383@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-162132383
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Sorry for the late followup: I just tried using an existing configuration.nix as the userdata to a fresh 15.09 instance, an I no dice. The new instance comes up with the stock configuration.nix, with the intended one appearing in /root/user-data. Am I doing something wrong?
