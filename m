From: "mlieberman85" <mlieberman85@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest AMI doesn't resize root partition to match volume size
Date: Fri, 02 Feb 2018 19:38:13 +0000
Message-ID: <34538.c362685123@nixpkgs.nixlore.dev>
In-Reply-To: <34538@nixpkgs.nixlore.dev>
References: <34538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34538#issuecomment-362685123
X-GitHub-Login: mlieberman85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to confirm using an m4 instance works. Using an m5 appears to use nvme for ebs volumes which doesn't work.
