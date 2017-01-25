From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 19
Date: Wed, 25 Jan 2017 12:36:50 +0000
Message-ID: <22128.c275097635@nixpkgs.nixlore.dev>
In-Reply-To: <22128@nixpkgs.nixlore.dev>
References: <22128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22128#issuecomment-275097635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`webkitgtk`: the version on master should be OK, but we have 2.12 as the default on 16.09, so it's probably vulnerable.  I can't see any complaints since we updated the default on master, and the versions should be compatible (in this direction), so I think we should switch.
