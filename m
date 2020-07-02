From: "deifactor" <deifactor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Thu, 02 Jul 2020 21:53:32 +0000
Message-ID: <82455.c653235601@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-653235601
X-GitHub-Login: deifactor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another datapoint: I was able to get my 3B+ to boot fine using 5.4.50 (by setting `boot.kernelPackages = pkgs.linuxPackages_5_4`). Using 5.7 didn't work, though I'm not sure if it was a complete hang or just the 'boots but HDMI breaks' issue.
