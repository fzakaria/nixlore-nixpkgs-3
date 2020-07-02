From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia optimus: display-manager restarts on system upgrades
Date: Thu, 02 Jul 2020 15:47:18 +0000
Message-ID: <86123.c653084029@nixpkgs.nixlore.dev>
In-Reply-To: <86123@nixpkgs.nixlore.dev>
References: <86123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86123#issuecomment-653084029
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah I'm also using `hardware.nvidia.prime.offload`, but I have no processes listed by `nvidia-smi`, and yet my laptop keeps restarting display-manager on upgrades.
