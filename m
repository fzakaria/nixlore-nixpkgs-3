From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Wed, 25 Mar 2015 15:25:36 +0000
Message-ID: <6662.c86081468@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-86081468
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I tried `stopIfChanged = false` and that didn't work, but didn't notice `restartIfChanged`! I'll give that a go, thanks :smile:
