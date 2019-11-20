From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-smi only reporting 3/4 GPUs while Ubuntu reports 4/4 GPUs
Date: Wed, 20 Nov 2019 08:31:24 +0000
Message-ID: <73804.c555896617@nixpkgs.nixlore.dev>
In-Reply-To: <73804@nixpkgs.nixlore.dev>
References: <73804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73804#issuecomment-555896617
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add extra detail, the above configuration results in xserver failing to start up. And goes into a loop, then the screen goes blank.

So I've not been able to successfully run the X GUI on the server either. But when I disabled the xserver, and just go straight to tty1, I only get nvidia-smi showing only 3 GPUs.

If I don't disable xserver and it's still breaks, I switch to tty2/tty3, and run nvidia-smi and only shows 3 GPUs.
