From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Machine unbootable with ati_unfree driver
Date: Mon, 14 Aug 2017 00:56:24 +0000
Message-ID: <24210.c322078998@nixpkgs.nixlore.dev>
In-Reply-To: <24210@nixpkgs.nixlore.dev>
References: <24210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24210#issuecomment-322078998
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into a similar issue, I don't think my machine is kernel panicking since I can login and do stuff but X which used to run fine doesn't run since I told it to use the amd_unfree driver. When I did a `nixos-rebuild switch` and reboot and login I just get dropped into a shell as if I didn't have X enabled. This is on latest NixOS 17.03.
