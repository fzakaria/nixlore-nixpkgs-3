From: "SorraTheOrc" <SorraTheOrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Mon, 08 Sep 2014 16:50:03 +0000
Message-ID: <3986.c54850361@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-54850361
X-GitHub-Login: SorraTheOrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rbvermaa I'm here what more do you need in the way of technical support ;-) (probably someone with more technical skills than me, but at least I know who to ask)

You can use a working Linux machine in Azure (for example standard Ubuntu machine based on azure gallery image) and attach the OS disk of failed NixOS as a data disk to this Ubuntu VM. Once you checked the log, you can detach and delete the data disk.
