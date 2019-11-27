From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Wed, 27 Nov 2019 05:58:42 +0000
Message-ID: <7696.c558942427@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-558942427
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to revive an ancient thread but I'm having exactly (?) the same problem on NixOS master, 17.09, and 17.03 at the moment. I'm using a Nvidia GTX 980 and it used to work on NixOS on this machine but has suddenly (?) stopped working - no signal on DVI port - and I'm seeing the same things in the logs (two PCI devices detected, no devices found, no screens found.)

I have tried twiddling the X drivers list with combinations of intel/nvidia/nvidiaBeta but it hasn't worked for me as it has for others. Help?
