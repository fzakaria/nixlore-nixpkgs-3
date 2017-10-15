From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireless interface not showing up for ralink usb
Date: Sun, 15 Oct 2017 15:48:57 +0000
Message-ID: <30422.c336720640@nixpkgs.nixlore.dev>
In-Reply-To: <30422@nixpkgs.nixlore.dev>
References: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422#issuecomment-336720640
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you've got the required firmware installed. Take a look [here](https://github.com/NixOS/nixpkgs/tree/2231575a7ddd768fbce7d8f0c75926e5f1ee5c95/pkgs/os-specific/linux/firmware) to see which firmware packages NixOS has (make sure to change the branch to your release branch). Also check [here](https://wiki.debian.org/rt2800usb) for general info on using the driver.
