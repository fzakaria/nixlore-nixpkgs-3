From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Sun, 24 Mar 2019 06:02:38 +0000
Message-ID: <6265.c475931219@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-475931219
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomfitzhenry there are quite a few variables that influence the booting process:

1. Was this on a Macbook?
2. If not Macbook, was it using UEFI or legacy bios? (Usually an option in the firmware options)
3. Did you burn the image using UNetBootin, dd or something else?
