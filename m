From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Tue, 03 Apr 2018 00:57:04 +0000
Message-ID: <38116.c378093981@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-378093981
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I live in China and the connectivity to your default repo through the Great FireWall (GFW) is very, very poor. It took literally all day yesterday to get a very minimal SSH-only install all the way through to the grub2 error above. I changed the config file to grub1 and re-invoked nixos-install and that seems to have provoked(?) a complete rebuild of everything(?) which ran all night and is still not done this morning. Most other Linux distros I am familiar with have multiple mirrors, including some inside the GFW. It is currently not clear to me that NixOS has any other repo mirrors, in or outside of the GFW, and how to select and use one if it exists.
