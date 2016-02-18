From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install nixos (minimal image) in qemu VM
Date: Thu, 18 Feb 2016 21:52:58 +0000
Message-ID: <13106.c185937976@nixpkgs.nixlore.dev>
In-Reply-To: <13106@nixpkgs.nixlore.dev>
References: <13106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13106#issuecomment-185937976
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need a partition table on the drive to install GRUB on it.
