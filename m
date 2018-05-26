From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update policy of linux_latest in stable channels
Date: Sat, 26 May 2018 16:42:03 +0000
Message-ID: <41100.c392273062@nixpkgs.nixlore.dev>
In-Reply-To: <41100@nixpkgs.nixlore.dev>
References: <41100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41100#issuecomment-392273062
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. I would not anticipate any trouble. I am already cherry-picking all the LTS kernels into `stable`. I can just do the same for `latest`.
The reason I am currently not doing it is that if any of the kernel modules break, we may be in for additional trouble. (as we currently are with 4.16 and ZFS, which does not work)
