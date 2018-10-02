From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for partitioning instructions issues
Date: Tue, 02 Oct 2018 03:49:07 +0000
Message-ID: <47602.c426139692@nixpkgs.nixlore.dev>
In-Reply-To: <47602@nixpkgs.nixlore.dev>
References: <47602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47602#issuecomment-426139692
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think people who have a preference among these tools need only a line «if you prefer fdisk, it is also available» and maybe an internal link to instructions for installing extra tools in case someone wants sfdisk.

Parted probably has the lowest risk of instructions doing something but not the expected thing.

(and partitioning — or tools with single-letter commands — is not something needed for NixOS use after installation, so the obscurity filter does not even select for people who would be happier NixOS users)
