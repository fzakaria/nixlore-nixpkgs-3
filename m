From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid installation instructions
Date: Fri, 18 Jan 2019 10:13:06 +0000
Message-ID: <54181.c455495576@nixpkgs.nixlore.dev>
In-Reply-To: <54181@nixpkgs.nixlore.dev>
References: <54181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54181#issuecomment-455495576
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's exactly the same?

I'd try to detect the operating system and based on that render the version of interest with a link to other operating systems and show the operating system dependent version. 

Or, simpler:  `dd bs=1000000 if=nix.iso of=/dev/rdiskN`. Additionally, I would display the version of the command pointing at the latest graphical stable iso.
