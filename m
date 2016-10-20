From: "pradeepcheers" <pradeepcheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install NixOS on Thinkpad x1 carbon
Date: Thu, 20 Oct 2016 21:31:28 +0000
Message-ID: <19440.c255234283@nixpkgs.nixlore.dev>
In-Reply-To: <19440@nixpkgs.nixlore.dev>
References: <19440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19440#issuecomment-255234283
X-GitHub-Login: pradeepcheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck!!! Tried so many things. 
Now the installation step shows success and asked me to set password and the the installation success message is displayed but after reboot just loads the boot menu. Nothing is installed.

@domenkozar, I have attached the screenshots. The installation failed then I changed the property
`boot.loader.grub.device = "/dev/sda";` to `boot.loader.grub.device = "nodev";`. Now the installation is successful but doesn't boot nixos after reboot!
