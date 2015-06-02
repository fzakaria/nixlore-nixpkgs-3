From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostname error check for fetch-ec2 job
Date: Tue, 02 Jun 2015 14:18:48 +0000
Message-ID: <8126.c107970552@nixpkgs.nixlore.dev>
In-Reply-To: <8126@nixpkgs.nixlore.dev>
References: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126#issuecomment-107970552
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That hostname code also doesn't seem to apply very often, unless you build custom EC2 images, since hostname defaults to `nixos`. Not sure if it should...
