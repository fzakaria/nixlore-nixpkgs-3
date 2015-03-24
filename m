From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Tue, 24 Mar 2015 03:05:55 +0000
Message-ID: <6662.c85319118@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85319118
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to experiment with making this better, but would appreciate some guidance on how to develop on the EC2 images. I'm currently calling `./create-ebs-amis.py --region us-east-1 --hvm` in the nixos maintainers scripts, and that gives me an AMI, but I don't think it necessarily spawns one from my `<nixpkgs>` (it takes a channel argument) so I'm at a bit of a loss as to how to test changes incrementally. Anyone have any hints? This stuff isn't really documented anywhere as far as I can tell...
