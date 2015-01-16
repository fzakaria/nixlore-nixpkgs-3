From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a Macbook Pro Retina using unetbootin results in a boot error message.
Date: Fri, 16 Jan 2015 09:05:40 +0000
Message-ID: <5798.c70225977@nixpkgs.nixlore.dev>
In-Reply-To: <5798@nixpkgs.nixlore.dev>
References: <5798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5798#issuecomment-70225977
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having re-read the instructions, I believe they don't make much sense. 

AFAIK, the second part refers to the a file that you can edit after using unetbootin to prepare the usb stick:
"Edit loader/entries/nixos-livecd.conf on the drive and change the root= field in the options line to point to your drive (see the documentation on root= in the kernel documentation for more details)."

I don't have access to a system with UEFI, but I'm sure I've used unetbooting and edited this file previously when helping others to install NixOS on a system using UEFI. It would be great if someone could clarify the situation.
