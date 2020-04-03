From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Fri, 03 Apr 2020 19:27:07 +0000
Message-ID: <82455.c608618064@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-608618064
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the following unmodified image:

 * https://hydra.nixos.org/build/115752495

I was able to successfully boot to the VT prompt, on a Raspberry Pi 3B (non-plus)

**Fellow users, can you report the status with this image, by stating conclusively which Raspberry Pi board you are using?**

I wonder if the display being used is also an issue. Some marginal behaviour in the kernel related to the use of your particular display with the vc4 modesetting driver.

I have tested using a Nexdock as the display.
