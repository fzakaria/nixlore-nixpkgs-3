From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Thu, 30 Apr 2015 03:12:35 +0000
Message-ID: <7370.c97647582@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97647582
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are already scripts in in nixpkgs to automate the creation of EBS-backed AMIs as well, near the one I mentioned earlier. All the stuff is in [here](https://github.com/NixOS/nixpkgs/tree/master/nixos/maintainers/scripts/ec2).
