From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Mon, 01 May 2017 14:50:30 +0000
Message-ID: <25075.c298347144@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-298347144
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c, you need to map the gm108 to the correct chip name and then add a call to ```link_files``` - I used this for mapping the current ones:
https://nouveau.freedesktop.org/wiki/CodeNames/#NV110

I unfortunately do not know which file to map to for the gm108.
