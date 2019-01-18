From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid installation instructions
Date: Fri, 18 Jan 2019 11:14:16 +0000
Message-ID: <54181.c455512243@nixpkgs.nixlore.dev>
In-Reply-To: <54181@nixpkgs.nixlore.dev>
References: <54181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54181#issuecomment-455512243
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's exactly the same?

I guess the intention is to avoid using nix-installed `dd`, as that would be GNU one even if on macOS.

> I'd try to detect the operating system and based on that render the version of interest with a link to other operating systems and show the operating system dependent version.

I'm against that approach.  Detection like this is bad for "portability".  It's better to be explicit and provide system-specific section like we do now.  The line you refer to is in sub-section titled "On macOS".
