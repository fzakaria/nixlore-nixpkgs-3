From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aircrack-ng: "airmon-ng start" complains that "iw" is not available
Date: Thu, 04 Aug 2016 07:03:24 +0000
Message-ID: <9901.c237470022@nixpkgs.nixlore.dev>
In-Reply-To: <9901@nixpkgs.nixlore.dev>
References: <9901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9901#issuecomment-237470022
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aircrack now works, but it still complains about missing required software for the airmon functionality: ethtool, lsusb (found in usbutils) and iw. Should these be runtime dependencies of aircrack? Some of its functionality won't work without these, but they can be installed manually and it will work. This is on current unstable.
