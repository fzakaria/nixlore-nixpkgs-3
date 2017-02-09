From: "rongcuid" <rongcuid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access shared folder in virtualbox appliance
Date: Thu, 09 Feb 2017 21:25:20 +0000
Message-ID: <15760.c278778384@nixpkgs.nixlore.dev>
In-Reply-To: <15760@nixpkgs.nixlore.dev>
References: <15760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15760#issuecomment-278778384
X-GitHub-Login: rongcuid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, seems ridiculous, but if I move the mount points to `/mnt`, it actually works. So the wiki is wrong, but I still can't access `/media`
