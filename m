From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Tue, 24 Mar 2015 13:26:14 +0000
Message-ID: <6662.c85494763@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85494763
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, thanks! How did you test this stuff as you were writing it? I mostly
want to build an image from a custom nixpkgs clone and don't have an easy
setup with a channel.

On Tuesday, March 24, 2015, Rob Vermaas notifications@github.com wrote:

> Yes, EBS creation currently is done 'on ec2' and uses a channel. As Amazon
> EC2 now supports uploading an image for EBS (previously only possible for
> S3 backed images), we should use this import facility and rewrite the
> create-ebs-amis.py script to use that.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85392361.
