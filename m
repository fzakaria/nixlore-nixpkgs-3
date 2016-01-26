From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 EBS instances use ephemeral disks for /nix unionfs
Date: Tue, 26 Jan 2016 08:02:25 +0000
Message-ID: <12613.c174882736@nixpkgs.nixlore.dev>
In-Reply-To: <12613@nixpkgs.nixlore.dev>
References: <12613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12613#issuecomment-174882736
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `deployment.ec2.ebsInitialRootDiskSize = 100;` etc. might help.
