From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Mon, 01 Jun 2020 14:21:08 +0000
Message-ID: <22211.c636888671@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-636888671
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue I've faced is that after adding some packages on a NixOS instance, I run short of space, so I resize the EBS volume and try to install `cloud-utils`(growpart) but Nix fails with "no storage left on device". 

I've just destroyed the instance in that case, but maybe the NixOS AMI could include `cloud-utils` by default?
