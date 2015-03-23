From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does the EC2 image builder need to run in a VM?
Date: Mon, 23 Mar 2015 21:26:27 +0000
Message-ID: <6956.c85204881@nixpkgs.nixlore.dev>
In-Reply-To: <6956@nixpkgs.nixlore.dev>
References: <6956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6956#issuecomment-85204881
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also not clear to me why the `system.build.amazonImage` derivation needs to be in config, as opposed to just letting me generate the AMI from an arbitrary linux installation.
