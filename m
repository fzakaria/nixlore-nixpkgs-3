From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 01 Feb 2017 07:51:42 +0000
Message-ID: <22241.c276593873@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-276593873
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood: there's a security problem &ndash; 4.8 isn't supported upstream anymore, and it will probably become vulnerable within weeks.  If it isn't vulnerable already and someone adds support for 4.9 soon, it might be a simple short-term solution.

Longer-term possibility: take kernel patches e.g. from [Ubuntu 16.10](http://packages.ubuntu.com/yakkety/linux-generic), as it's to be supported until July.
