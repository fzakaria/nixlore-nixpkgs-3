From: "ZoomRmc" <ZoomRmc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager keeps store-paths as part of virtual machines configuration
Date: Wed, 20 Mar 2019 13:50:10 +0000
Message-ID: <1200.c474837425@nixpkgs.nixlore.dev>
In-Reply-To: <1200@nixpkgs.nixlore.dev>
References: <1200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1200#issuecomment-474837425
X-GitHub-Login: ZoomRmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just have ran into the same problem on 18.09.2360
The machine was suspended and didn't want to wake up, on rebooting got the same error with stored qemu-kvm path, had to manually edit xml.
Have I detected a possible regression?
